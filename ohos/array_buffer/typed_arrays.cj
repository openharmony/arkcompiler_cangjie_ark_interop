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

import ohos.labels.APILevel

/**
 * A typed array of 8-bit integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Int8Array {
    private static let codec = Int8Codec()

    private let impl: TypedArrayImpl<Int8>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Int8 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Int8 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Int8 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Int8): Unit {
        impl.set(index, value)
    }

    /**
     * Creates an Int8Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<Int8>(length, Int8Array.codec)
    }

    /**
     * Creates an Int8Array from the given element values.
     *
     * @param { Array<Int8> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Int8>) {
        this.impl = TypedArrayImpl<Int8>(values, Int8Array.codec)
    }

    /**
     * Creates an Int8Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset - Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Int8Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<Int8>(buffer, byteOffset, length, Int8Array.codec, "Int8Array")
    }
}

/**
 * A typed array of 8-bit unsigned integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class UInt8Array {
    private static let codec = UInt8Codec()

    private let impl: TypedArrayImpl<UInt8>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { UInt8 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): UInt8 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { UInt8 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: UInt8): Unit {
        impl.set(index, value)
    }

    /**
     * Creates a UInt8Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<UInt8>(length, UInt8Array.codec)
    }

    /**
     * Creates a UInt8Array from the given element values.
     *
     * @param { Array<UInt8> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<UInt8>) {
        this.impl = TypedArrayImpl<UInt8>(values, UInt8Array.codec)
    }

    /**
     * Creates a UInt8Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the UInt8Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<UInt8>(buffer, byteOffset, length, UInt8Array.codec, "UInt8Array")
    }
}

/**
 * A typed array of 16-bit integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Int16Array {
    private static let codec = Int16Codec()

    private let impl: TypedArrayImpl<Int16>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Int16} Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Int16 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Int16 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Int16): Unit {
        impl.set(index, value)
    }

    /**
     * Creates an Int16Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<Int16>(length, Int16Array.codec)
    }

    /**
     * Creates an Int16Array from the given element values.
     *
     * @param { Array<Int16> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Int16>) {
        this.impl = TypedArrayImpl<Int16>(values, Int16Array.codec)
    }

    /**
     * Creates an Int16Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Int16Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<Int16>(buffer, byteOffset, length, Int16Array.codec, "Int16Array")
    }
}

/**
 * A typed array of 16-bit unsigned integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class UInt16Array {
    private static let codec = UInt16Codec()

    private let impl: TypedArrayImpl<UInt16>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { UInt16 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): UInt16 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { UInt16 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: UInt16): Unit {
        impl.set(index, value)
    }

    /**
     * Creates a UInt16Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<UInt16>(length, UInt16Array.codec)
    }

    /**
     * Creates a UInt16Array from the given element values.
     *
     * @param { Array<UInt16> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<UInt16>) {
        this.impl = TypedArrayImpl<UInt16>(values, UInt16Array.codec)
    }

    /**
     * Creates a UInt16Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the UInt16Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<UInt16>(buffer, byteOffset, length, UInt16Array.codec, "UInt16Array")
    }
}

/**
 * A typed array of 32-bit integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Int32Array {
    private static let codec = Int32Codec()

    private let impl: TypedArrayImpl<Int32>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Int32 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Int32 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Int32 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Int32): Unit {
        impl.set(index, value)
    }

    /**
     * Creates an Int32Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<Int32>(length, Int32Array.codec)
    }

    /**
     * Creates an Int32Array from the given element values.
     *
     * @param { Array<Int32> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Int32>) {
        this.impl = TypedArrayImpl<Int32>(values, Int32Array.codec)
    }

    /**
     * Creates an Int32Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Int32Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<Int32>(buffer, byteOffset, length, Int32Array.codec, "Int32Array")
    }
}

/**
 * A typed array of 32-bit unsigned integer values. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class UInt32Array {
    private static let codec = UInt32Codec()

    private let impl: TypedArrayImpl<UInt32>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { UInt32 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): UInt32 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { UInt32 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: UInt32): Unit {
        impl.set(index, value)
    }

    /**
     * Creates a UInt32Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<UInt32>(length, UInt32Array.codec)
    }

    /**
     * Creates a UInt32Array from the given element values.
     *
     * @param { Array<UInt32> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<UInt32>) {
        this.impl = TypedArrayImpl<UInt32>(values, UInt32Array.codec)
    }

    /**
     * Creates a UInt32Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the UInt32Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<UInt32>(buffer, byteOffset, length, UInt32Array.codec, "UInt32Array")
    }
}

/**
 * The typed array represents an array of 32-bit float numbers. The contents are initialized to 0.
 */
@!APILevel[
    since: "26.1.0"
]
public class Float32Array {
    private static let codec = Float32Codec()

    private let impl: TypedArrayImpl<Float32>

    /**
     * Number of elements in the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop length: Int64 {
        get() { impl.length }
    }

    /**
     * Number of bytes occupied by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() { impl.byteLength() }
    }

    /**
     * Offset between the typed array and the start position of the ArrayBuffer.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteOffset: Int64 {
        get() { impl.byteOffset }
    }

    /**
     * Bottom-layer buffer used by the typed array.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop buffer: ArrayBuffer {
        get() { impl.buffer }
    }

    /**
     * Reads the element at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @returns { Float32 } Returns the element value.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64): Float32 {
        impl.get(index)
    }

    /**
     * Writes the element value at the given index.
     *
     * @param { Int64 } index - Indicates the element index.
     * @param { Float32 } value - Indicates the element value to write.
     * @throws { IllegalArgumentException } - if index is negative or not less than the number of elements.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public operator func [](index: Int64, value!: Float32): Unit {
        impl.set(index, value)
    }

    /**
     * Creates a Float32Array with the given length.
     *
     * @param { Int64 } length - Indicates the number of elements.
     * @throws { IllegalArgumentException } - if length is negative or exceeds the maximum number of elements allowed for this type.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(length: Int64) {
        this.impl = TypedArrayImpl<Float32>(length, Float32Array.codec)
    }

    /**
     * Creates a Float32Array from the given element values.
     *
     * @param { Array<Float32> } values - Indicates the element values.
     * @throws { IllegalArgumentException } - if the total bytes of the element values exceed 2147483647.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(values: Array<Float32>) {
        this.impl = TypedArrayImpl<Float32>(values, Float32Array.codec)
    }

    /**
     * Creates a Float32Array view over the given ArrayBuffer.
     *
     * @param { ArrayBuffer } buffer - ArrayBuffer object used to construct the Int8Array.
     * @param { Int64 } byteOffset -  Byte offset of the buffer, beginning at 0. The default value is **0**.
     * @param { Int64 } length - Length of the Float32Array. The default value is **-1**,
     *      meaning the view covers the remaining bytes of the buffer starting from byteOffset.
     * @throws { IllegalArgumentException } - if byteOffset or length is out of the buffer bounds, or misaligned with the bytes per element.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(buffer: ArrayBuffer, byteOffset!: Int64 = 0, length!: Int64 = -1) {
        this.impl = TypedArrayImpl<Float32>(buffer, byteOffset, length, Float32Array.codec, "Float32Array")
    }
}
