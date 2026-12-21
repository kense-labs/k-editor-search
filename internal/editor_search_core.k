namespace editor_search_core;

inline fn matches_at(src: const u8[:], pos: i64, needle: const u8[:]) -> bool {
    if pos + needle.len > src.len { return false; }
    for j in 0..needle.len {
        let k = pos + j; if k < 0 || k >= src.len || src[k] != needle[j] { return false; }
    }
    return true;
}
