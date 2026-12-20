import std;
import search_synonym from "..";

fn main() {
    let r1 = search_synonym::expand_query(1, 5);
    assert(r1.ok && r1.total_terms == 3 && r1.added_synonyms == 2);
    let r2 = search_synonym::expand_query(1, 2);
    assert(r2.ok && r2.total_terms == 2 && r2.added_synonyms == 1);
    let r3 = search_synonym::expand_query(9, 5);
    assert(r3.ok && r3.total_terms == 1 && r3.added_synonyms == 0);

    let bad = search_synonym::expand_query(0, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(search_synonym::synonym_diagnostic(bad.rc) == "invalid query term id or max_terms");
    print("E2E OK");
}
