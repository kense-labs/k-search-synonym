namespace search_synonym;

import std;
import .internal.search_synonym_core;

struct ExpandReply {
    ok:             bool = false,
    rc:             i64  = 0,
    total_terms:    i64  = 0,
    added_synonyms: i64  = 0,
}

inline fn synonym_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid query term id or max_terms";
}

inline fn expand_query(term_id: i64, max_terms: i64) -> ExpandReply {
    if term_id <= 0 || max_terms <= 0 {
        return ExpandReply { ok: false, rc: 1, total_terms: 0, added_synonyms: 0 };
    }
    var expanded: i64 = 1;
    let target_grp = search_synonym_core::group_of(term_id);
    if target_grp > 0 {
        for i in 1..7 {
            let grp = search_synonym_core::group_of(i);
            if grp == target_grp && i != term_id && expanded < max_terms {
                expanded += 1;
            }
        }
    }
    return ExpandReply { ok: true, rc: 0, total_terms: expanded, added_synonyms: expanded - 1 };
}
