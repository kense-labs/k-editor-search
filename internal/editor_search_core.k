namespace editor_search_core;

fn matches_at(src: const u8[:], pos: i64, needle: const u8[:]) -> bool {
    if pos + needle.len > src.len { return false; }
    for j in 0..needle.len {
        if src[pos + j] != needle[j] { return false; }
    }
    return true;
}
