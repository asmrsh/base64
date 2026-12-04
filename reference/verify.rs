use base64::{DecodeSliceError, Engine, engine::general_purpose::STANDARD};

unsafe extern "C" {
    fn base64_encode(p: *const u8, n: usize, out: *mut u8, capacity: usize) -> isize;
    fn base64_decode(p: *const u8, n: usize, out: *mut u8, capacity: usize) -> isize;
}

fn check_decode(data: &[u8], capacity: usize) {
    let mut expected = vec![0xA5; capacity + 8];
    let mut actual = expected.clone();
    let code = match STANDARD.decode_slice(data, &mut expected[..capacity]) {
        Ok(n) => n as isize,
        Err(DecodeSliceError::OutputSliceTooSmall) => -1,
        Err(DecodeSliceError::DecodeError(_)) => -2,
    };
    assert_eq!(
        unsafe { base64_decode(data.as_ptr(), data.len(), actual.as_mut_ptr(), capacity) },
        code
    );
    if code >= 0 {
        assert_eq!(actual, expected);
    }
    assert_eq!(actual[capacity..], [0xA5; 8]);
}

fn verify_base64(data: &[u8]) {
    for n in (0..=2048).chain([4095, 4096, 4097, 8192]) {
        let input = &data[..n];
        let length = base64::encoded_len(n, true).unwrap();
        for capacity in [length.saturating_sub(1), length, length + 8] {
            let mut expected = vec![0xA5; capacity + 8];
            let mut actual = expected.clone();
            let result = STANDARD.encode_slice(input, &mut expected[..capacity]);
            assert_eq!(
                unsafe { base64_encode(input.as_ptr(), n, actual.as_mut_ptr(), capacity) },
                result.map_or(-1, |size| size as isize)
            );
            assert_eq!(actual, expected);
            if capacity >= length {
                check_decode(&actual[..length], n);
                check_decode(&actual[..length], n.saturating_sub(1));
                if length > 0 {
                    actual[length / 2] = b'!';
                    check_decode(&actual[..length], n + 8);
                }
            }
        }
    }
    for bad in [
        b"A".as_slice(),
        b"AAA",
        b"Zh==",
        b"Zg=",
        b"Zg===",
        b"AA\nA",
        &[255; 4],
    ] {
        check_decode(bad, 16);
    }
    println!("base64: 2053 input lengths, exact and short buffers, malformed input");
}

fn main() {
    let _ = option_env!("ASMR_VERIFY_LINK");
    let mut state = 0x48d6_62ae_914e_9f31_u64;
    let data: Vec<u8> = (0..65536)
        .map(|_| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            state as u8
        })
        .collect();
    verify_base64(&data);
}
