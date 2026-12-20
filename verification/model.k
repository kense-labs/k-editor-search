import std;
import editor_search from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s_i in 0..3 {
        for n_i in 0..3 {
            for r_i in 0..3 {
                let src: const u8[:] = if s_i == 0 { "aaabaa" } else if s_i == 1 { "xyxy" } else { "hello" };
                let nd:  const u8[:] = if n_i == 0 { "" } else if n_i == 1 { "aa" } else { "xy" };
                let rp:  const u8[:] = if r_i == 0 { "" } else if r_i == 1 { "Z" } else { "0123456789012345678901234567890123" };
                let cnt = if n_i == 0 { 0 } else if s_i == 0 && n_i == 1 { 2 } else if s_i == 1 && n_i == 2 { 2 } else { 0 };
                let elen = src.len - cnt * nd.len + cnt * rp.len;
                let exp = nd.len > 0 && elen <= 63;
                let res = editor_search::replace_all(src, nd, rp);
                let post = if exp {
                    res.rc == 0 && res.count == cnt && res.out_len == elen && res.output.len == elen
                } else {
                    res.rc > 0 && res.count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
