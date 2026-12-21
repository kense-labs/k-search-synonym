namespace search_synonym_core;

import std;

inline fn group_of(term_id: i64) -> i64 {
    if term_id >= 1 && term_id <= 3 { return 1; }
    if term_id >= 4 && term_id <= 5 { return 2; }
    return 0;
}
