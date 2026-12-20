import std;
import editor_search from "..";

fn main() {
    let r = editor_search::replace_all("foo bar foo", "foo", "baz");
    assert(r.ok && r.count == 2 && r.output[..] == "baz bar baz");

    let bad = editor_search::replace_all("abc", "", "x");
    assert(!bad.ok && bad.rc == 1);
    assert(editor_search::search_diagnostic(bad.rc) == "empty_search_needle");

    let miss = editor_search::replace_all("hello", "zz", "yy");
    assert(miss.ok && miss.count == 0 && miss.output[..] == "hello");
    print("E2E OK");
}
