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
    assert(editor_search::search_diagnostic(0) == "ok");
    assert(editor_search::search_diagnostic(1) == "empty_search_needle");
    assert(editor_search::search_diagnostic(2) == "replace_output_overflow");
    assert(editor_search::search_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
