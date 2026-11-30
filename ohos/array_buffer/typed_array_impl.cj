/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

 // The Cangjie API is in Beta. For Details on its capabilities and limitations, please refer to the README file.

package ohos.array_buffer

/**
 * Per-type element codec of a typed array view: assembles an element from the
 * backing bytes (little-endian, the OHOS platform order) and disassembles it
 * back. One implementation per element type; the typed array classes keep no
 * per-type logic of their own.
 */
internal interface TypedArrayCodec<T> {
    /**
     * Number of bytes occupied by one element (1, 2 or 4).
     */
    func bytesPerElement(): Int64

    /**
     * Reads one element from `data` starting at byte position `pos`.
     * `pos` and `pos + bytesPerElement()` are pre-validated by the caller.
     */
    func read(data: Array<UInt8>, pos: Int64): T

    /**
     * Writes element `value` into `data` starting at byte position `pos`.
     * `pos` and `pos + bytesPerElement()` are pre-validated by the caller.
     */
    func write(data: Array<UInt8>, pos: Int64, value: T): Unit
}

// Integer shifts in Cangjie keep the machine bit pattern (Int16(0xFF) << 8
// yields 0xFF00), so the read paths below assemble the two's-complement
// layout directly. Type conversions, in contrast, are range-checked, so the
// signed 8-bit codec goes through Int64 to reinterpret the byte.
internal class Int8Codec <: TypedArrayCodec<Int8> {
    public func bytesPerElement(): Int64 {
        1
    }

    public func read(data: Array<UInt8>, pos: Int64): Int8 {
        let wide = Int64(data[pos])
        if (wide >= 128) {
            Int8(wide - 256)
        } else {
            Int8(wide)
        }
    }

    public func write(data: Array<UInt8>, pos: Int64, value: Int8): Unit {
        data[pos] = UInt8(Int64(value) & 0xFF)
    }
}

internal class UInt8Codec <: TypedArrayCodec<UInt8> {
    public func bytesPerElement(): Int64 {
        1
    }

    public func read(data: Array<UInt8>, pos: Int64): UInt8 {
        data[pos]
    }

    public func write(data: Array<UInt8>, pos: Int64, value: UInt8): Unit {
        data[pos] = value
    }
}

internal class Int16Codec <: TypedArrayCodec<Int16> {
    public func bytesPerElement(): Int64 {
        2
    }

    public func read(data: Array<UInt8>, pos: Int64): Int16 {
        Int16(data[pos]) | (Int16(data[pos + 1]) << 8)
    }

    public func write(data: Array<UInt8>, pos: Int64, value: Int16): Unit {
        data[pos] = UInt8(value & 0xFF)
        data[pos + 1] = UInt8((value >> 8) & 0xFF)
    }
}

internal class UInt16Codec <: TypedArrayCodec<UInt16> {
    public func bytesPerElement(): Int64 {
        2
    }

    public func read(data: Array<UInt8>, pos: Int64): UInt16 {
        UInt16(data[pos]) | (UInt16(data[pos + 1]) << 8)
    }

    public func write(data: Array<UInt8>, pos: Int64, value: UInt16): Unit {
        data[pos] = UInt8(value & 0xFF)
        data[pos + 1] = UInt8((value >> 8) & 0xFF)
    }
}

internal class Int32Codec <: TypedArrayCodec<Int32> {
    public func bytesPerElement(): Int64 {
        4
    }

    public func read(data: Array<UInt8>, pos: Int64): Int32 {
        Int32(data[pos]) | (Int32(data[pos + 1]) << 8) |
            (Int32(data[pos + 2]) << 16) | (Int32(data[pos + 3]) << 24)
    }

    public func write(data: Array<UInt8>, pos: Int64, value: Int32): Unit {
        data[pos] = UInt8(value & 0xFF)
        data[pos + 1] = UInt8((value >> 8) & 0xFF)
        data[pos + 2] = UInt8((value >> 16) & 0xFF)
        data[pos + 3] = UInt8((value >> 24) & 0xFF)
    }
}

internal class UInt32Codec <: TypedArrayCodec<UInt32> {
    public func bytesPerElement(): Int64 {
        4
    }

    public func read(data: Array<UInt8>, pos: Int64): UInt32 {
        UInt32(data[pos]) | (UInt32(data[pos + 1]) << 8) |
            (UInt32(data[pos + 2]) << 16) | (UInt32(data[pos + 3]) << 24)
    }

    public func write(data: Array<UInt8>, pos: Int64, value: UInt32): Unit {
        data[pos] = UInt8(value & 0xFF)
        data[pos + 1] = UInt8((value >> 8) & 0xFF)
        data[pos + 2] = UInt8((value >> 16) & 0xFF)
        data[pos + 3] = UInt8((value >> 24) & 0xFF)
    }
}

internal class Float32Codec <: TypedArrayCodec<Float32> {
    public func bytesPerElement(): Int64 {
        4
    }

    public func read(data: Array<UInt8>, pos: Int64): Float32 {
        let bits = UInt32(data[pos]) | (UInt32(data[pos + 1]) << 8) |
            (UInt32(data[pos + 2]) << 16) | (UInt32(data[pos + 3]) << 24)
        Float32.fromBits(bits)
    }

    public func write(data: Array<UInt8>, pos: Int64, value: Float32): Unit {
        let bits = value.toBits()
        data[pos] = UInt8(bits & 0xFF)
        data[pos + 1] = UInt8((bits >> 8) & 0xFF)
        data[pos + 2] = UInt8((bits >> 16) & 0xFF)
        data[pos + 3] = UInt8((bits >> 24) & 0xFF)
    }
}

/**
 * The single implementation behind all seven public typed array classes: a
 * (buffer, byteOffset, length) view triple plus the per-type codec. All
 * validation and element access logic lives here; the public classes only
 * forward constructor calls, properties and indexing to an instance.
 */
internal class TypedArrayImpl<T> {
    /**
     * Shared backing buffer; multiple views may alias it without copying.
     */
    let buffer: ArrayBuffer

    /**
     * Byte offset of the first element within the buffer.
     */
    let byteOffset: Int64

    /**
     * Number of elements covered by the view.
     */
    let length: Int64

    let codec: TypedArrayCodec<T>

    let bytesPerElement: Int64

    /**
     * Creates a view of `elementCount` elements over a freshly allocated
     * zero-filled buffer.
     */
    init(elementCount: Int64, codec: TypedArrayCodec<T>) {
        let bpe = codec.bytesPerElement()
        checkLengthParam(elementCount, MAX_BYTE_LENGTH / bpe)
        this.buffer = ArrayBuffer(elementCount * bpe)
        this.byteOffset = 0
        this.length = elementCount
        this.codec = codec
        this.bytesPerElement = bpe
    }

    /**
     * Copies `values` element-by-element into a fresh view in order.
     */
    init(values: Array<T>, codec: TypedArrayCodec<T>) {
        let bpe = codec.bytesPerElement()
        this.buffer = ArrayBuffer(values.size * bpe)
        this.byteOffset = 0
        this.length = values.size
        this.codec = codec
        this.bytesPerElement = bpe
        var i: Int64 = 0
        while (i < values.size) {
            codec.write(this.buffer.data, i * bpe, values[i])
            i += 1
        }
    }

    /**
     * Zero-copy view over (part of) an existing buffer; keeps the -1 sentinel
     * expansion of the explicit length.
     */
    init(buffer: ArrayBuffer, byteOffset: Int64, length: Int64,
        codec: TypedArrayCodec<T>, typeName: String) {
        validateView(buffer, byteOffset, length, codec.bytesPerElement(), typeName)
        this.buffer = buffer
        this.byteOffset = byteOffset
        this.length = if (length == VIEW_LENGTH_AUTO) {
            (buffer.byteLength - byteOffset) / codec.bytesPerElement()
        } else {
            length
        }
        this.codec = codec
        this.bytesPerElement = codec.bytesPerElement()
    }

    /**
     * Number of bytes occupied by the view, i.e. `length * BYTES_PER_ELEMENT`.
     */
    func byteLength(): Int64 {
        length * bytesPerElement
    }

    /**
     * Reads the element at `index` (bounds-checked).
     */
    func get(index: Int64): T {
        checkElementIndex(index, length)
        return codec.read(buffer.data, byteOffset + index * bytesPerElement)
    }

    /**
     * Writes `value` at `index` (bounds-checked).
     */
    func set(index: Int64, value: T): Unit {
        checkElementIndex(index, length)
        codec.write(buffer.data, byteOffset + index * bytesPerElement, value)
    }
}
