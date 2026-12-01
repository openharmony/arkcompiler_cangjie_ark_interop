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
import ohos.business_exception.BusinessException

/**
 * Upper bound of a buffer byte length, aligned with the ArkTS runtime
 * (INT_MAX, see ets_runtime builtins_arraybuffer.cpp).
 */
internal const MAX_BYTE_LENGTH: Int64 = 2147483647

/**
 * Sentinel of the typed array view constructor: `length = -1` means the view
 * covers the remaining bytes of the buffer starting from byteOffset.
 */
internal const VIEW_LENGTH_AUTO: Int64 = -1

/**
 * Universal parameter-check error code of the OHOS error model, the same
 * 401 convention other ohos packages use for parameter errors.
 */
internal const ERR_PARAMETER_ERROR: Int32 = 401

/**
 * Normalizes a slice-style index against the given total length: a negative
 * value counts from the end (`v + total`) and the result is clamped to
 * [0, total]. Matches the ArkTS slice behavior (no exception on out-of-range).
 */
internal func normalizeIndex(value: Int64, total: Int64): Int64 {
    if (value < 0) {
        if (value < -total) {
            0
        } else {
            total + value
        }
    } else if (value > total) {
        total
    } else {
        value
    }
}

/**
 * Validates common arguments for `ArrayBuffer(byteLength)` and the element
 * count constructors of typed arrays.
 *
 * @throws BusinessException - if length is negative or exceeds the limit.
 */
internal func checkLengthParam(length: Int64, limit: Int64): Unit {
    if (length < 0 || length > limit) {
        throw BusinessException(ERR_PARAMETER_ERROR, 
            "Range Error: length ${length} is outside the bounds of the buffer")
    }
}

/**
 * Validates the (buffer, byteOffset, length) triple of a typed array view,
 * aligned with the ArkTS static runtime (escompat TypedArrays constructor):
 * - byteOffset must be within the buffer and a multiple of BYTES_PER_ELEMENT;
 * - an explicit length (>= 0) must fit the remaining bytes;
 * - the -1 sentinel expands to the remaining bytes and requires the remaining
 *   byte count to be exactly divisible by BYTES_PER_ELEMENT.
 *
 * @throws BusinessException - on any invalid combination.
 */
internal func validateView(buffer: ArrayBuffer, byteOffset: Int64, length: Int64,
    bytesPerElement: Int64, typeName: String): Unit {
    if (byteOffset < 0) {
        throw BusinessException(ERR_PARAMETER_ERROR, 
            "Range Error: byteOffset ${byteOffset} is outside the bounds of the buffer")
    }
    let bufferLength = buffer.byteLength
    let remainingBytes = bufferLength - byteOffset
    if (remainingBytes < 0) {
        throw BusinessException(ERR_PARAMETER_ERROR, 
            "Range Error: byteLength ${remainingBytes} is outside the bounds of the buffer with byteOffset ${byteOffset}")
    }
    if (byteOffset % bytesPerElement != 0) {
        throw BusinessException(ERR_PARAMETER_ERROR, 
            "Range Error: byteOffset ${byteOffset} should be a multiple of ${bytesPerElement} as ${typeName}.BYTES_PER_ELEMENT")
    }
    if (length == VIEW_LENGTH_AUTO) {
        if (remainingBytes % bytesPerElement != 0) {
            throw BusinessException(ERR_PARAMETER_ERROR, 
                "ArrayBuffer byteLength minus byteOffset should be a multiple of ${bytesPerElement} as ${typeName}.BYTES_PER_ELEMENT")
        }
        return
    }
    if (length < 0) {
        throw BusinessException(ERR_PARAMETER_ERROR, 
            "Range Error: length ${length} is outside the bounds of the buffer")
    }
    if (length > remainingBytes / bytesPerElement) {
        throw BusinessException(ERR_PARAMETER_ERROR, 
            "Range Error: length ${length} is outside the bounds of the buffer with byteOffset ${byteOffset}")
    }
}

/**
 * Validates an element index against the view length.
 *
 * @throws BusinessException - if index is negative or >= length.
 */
internal func checkElementIndex(index: Int64, length: Int64): Unit {
    if (index < 0 || index >= length) {
        throw BusinessException(ERR_PARAMETER_ERROR, "Range Error: invalid index")
    }
}

/**
 * Single implementation behind the `ArrayBuffer` shell, the same shell/impl
 * split as the typed arrays. It holds the backing storage and the byte
 * length, so a later storage swap (e.g. a native-backed store needed to
 * support detach/transfer) changes this class only; the shell, the typed
 * array views and the `ohos.*` consumers keep compiling unchanged.
 */
internal class ArrayBufferImpl {
    /**
     * Byte storage of the buffer. The array is zero-initialized on creation
     * and fully owned by the GC, so no manual lifetime handling is needed.
     * Typed array views alias this array directly (via the shell's `data`).
     */
    let data: Array<UInt8>

    /**
     * Cached byte length, always equal to `data.size`.
     */
    let byteLengthValue: Int64

    /**
     * Creates an impl with a zero-filled storage of the given byte length.
     */
    init(byteLength: Int64) {
        checkLengthParam(byteLength, MAX_BYTE_LENGTH)
        this.data = Array<UInt8>(byteLength, repeat: 0u8)
        this.byteLengthValue = byteLength
    }

    /**
     * Creates an impl backed by the given array (no copy).
     */
    init(data: Array<UInt8>) {
        this.data = data
        this.byteLengthValue = data.size
    }
}

/**
 * Represents a raw buffer of binary data, which is used to store data for the
 * different typed arrays. ArrayBuffers cannot be read from or written to directly,
 * but can be passed to a typed array to interpret the raw buffer as needed.
 * This type is provided for compatibility purposes, aligning with the existing APIs.
 */
@!APILevel[
    since: "26.1.0"
]
public class ArrayBuffer {
    /**
     * Backing implementation; the storage representation is encapsulated in
     * `ArrayBufferImpl` so a later swap does not touch this class.
     */
    private let impl: ArrayBufferImpl

    /**
     * Byte storage of the buffer. Internal (package-visible): typed array
     * views alias the array directly.
     */
    internal prop data: Array<UInt8> {
        get() {
            impl.data
        }
    }

    /**
     * Creates an ArrayBuffer with the given byte length.
     *
     * @param { Int64 } byteLength - Indicates the buffer size in bytes.
     */
    @!APILevel[
        since: "26.1.0",
        throwexception: true
    ]
    public init(byteLength: Int64) {
        this.impl = ArrayBufferImpl(byteLength)
    }

    /**
     * Creates an ArrayBuffer backed by the given array (no copy). Ownership
     * of the array is transferred to the buffer: the caller must not touch
     * it afterwards (pass `arr.clone()` first if an independent buffer is
     * wanted). Like `getRawData`, this is a system-internal zero-copy
     * channel: `protected` members are visible to `ohos.*` packages (one
     * Cangjie module) and rejected at compile time in application modules,
     * the `napi_create_external_arraybuffer` analogue.
     */
    protected init(data: Array<UInt8>) {
        this.impl = ArrayBufferImpl(data)
    }

    /**
     * Indicates the length of the ArrayBuffer in bytes.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public prop byteLength: Int64 {
        get() {
            impl.byteLengthValue
        }
    }

    /**
     * Selects a range of elements in this ArrayBuffer to create an ArrayBuffer.
     *
     * @param { Int64 } begin - Start index of the range. If a negative number is passed in, it refers to the index of
     *     `begin + arrayBuffer.byteLength`.
     * @param { Int64 } [end] - End index of the range (exclusive). If a negative number is passed in, it refers to the
     *     index of `end + arrayBuffer.byteLength`. The default value is the length of the original ArrayBuffer.
     * @returns { ArrayBuffer } New ArrayBuffer generated.
     */
    @!APILevel[
        since: "26.1.0"
    ]
    public func slice(begin: Int64, end!: Option<Int64> = None): ArrayBuffer {
        let total = impl.byteLengthValue
        let start = normalizeIndex(begin, total)
        let stop = match (end) {
            case Some(e) => normalizeIndex(e, total)
            case None => total
        }
        if (stop <= start) {
            return ArrayBuffer(0)
        }
        // `Array.slice` yields an O(1) shared view; `clone` materializes an
        // exact-size native copy so the result stays independent of this
        // buffer (the ArkTS slice contract) without an element loop.
        return ArrayBuffer(data.slice(start, stop - start).clone())
    }

    /**
     * System-internal raw-data channel. `protected` members are visible to
     * every `ohos.*` package (one Cangjie module) and rejected at compile
     * time in application modules, matching the native-only layering of
     * `napi_get_arraybuffer_info`.
     *
     * Returns the backing storage itself (no copy): a system package can
     * read and write the payload in place, or pin it for direct C access
     * with the array intrinsics the `Array<Byte>`-based FFI entry points
     * already use (`acquireArrayRawData(buffer.getRawData())`, then
     * `releaseArrayRawData`); the `ohos.ffi` conversion helpers
     * (`cjArr2CArr`/`cArr2cjArr`) remain available as the copying fallback.
     * The
     * name follows the OHOS vocabulary where "rawData" denotes an
     * ArrayBuffer's byte payload (`writeRawData(rawData: ArrayBuffer)`,
     * `getRawFileContent`); unlike std `String.rawData()` (unsafe) this is a
     * safe accessor to the GC-owned array.
     */
    protected func getRawData(): Array<UInt8> {
        impl.data
    }
}
