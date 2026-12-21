namespace editor_search;

import std;
import .internal.editor_search_core;

struct ReplaceResult {
    ok:      bool     = false,
    rc:      i64      = 0,
    count:   i64      = 0,
    out_len: i64      = 0,
    output:  u8[..63] = "",
}

inline fn search_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_search_needle"; }
    if rc == 2 { return "replace_output_overflow"; }
    return "unknown_error";
}

inline fn replace_all(src: const u8[:], needle: const u8[:], repl: const u8[:]) -> ReplaceResult {
    if needle.len == 0 {
        return ReplaceResult { ok: false, rc: 1, .. };
    }
    var buf: u8[>..] = [];
    var cnt: i64     = 0;
    var i:   i64     = 0;
    while i >= 0 && i < src.len {
        if editor_search_core::matches_at(src, i, needle) {
            buf.append(repl);
            cnt += 1;
            i += needle.len;
        } else {
            buf.push(src[i]);
            i += 1;
        }
        if buf.len > 63 {
            return ReplaceResult { ok: false, rc: 2, .. };
        }
    }
    var res = ReplaceResult { ok: true, rc: 0, count: cnt, out_len: buf.len, .. };
    res.output = buf[..];
    return res;
}
