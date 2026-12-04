#![no_std]

include!("panic.rs");

use base64::{DecodeSliceError, Engine, engine::general_purpose::STANDARD};
use core::slice;

#[unsafe(no_mangle)]
pub unsafe extern "C" fn base64_encode(
    p: *const u8,
    n: usize,
    out: *mut u8,
    capacity: usize,
) -> isize {
    if !matches!(base64::encoded_len(n, true), Some(length) if length <= isize::MAX as usize) {
        return -1;
    }
    let input = unsafe { slice::from_raw_parts(p, n) };
    let output = unsafe { slice::from_raw_parts_mut(out, capacity) };
    STANDARD
        .encode_slice(input, output)
        .map_or(-1, |length| length as isize)
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn base64_decode(
    p: *const u8,
    n: usize,
    out: *mut u8,
    capacity: usize,
) -> isize {
    let input = unsafe { slice::from_raw_parts(p, n) };
    let output = unsafe { slice::from_raw_parts_mut(out, capacity) };
    match STANDARD.decode_slice(input, output) {
        Ok(length) => length as isize,
        Err(DecodeSliceError::OutputSliceTooSmall) => -1,
        Err(DecodeSliceError::DecodeError(_)) => -2,
    }
}
