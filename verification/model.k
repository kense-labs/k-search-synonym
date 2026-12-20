import std;
import search_synonym from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tid in 0..7 {
        for mt in 0..4 {
            let exp = tid > 0 && mt > 0;
            var gsz: i64 = 1;
            if tid >= 1 && tid <= 3 { gsz = 3; }
            else if tid >= 4 && tid <= 5 { gsz = 2; }
            let wt = if gsz < mt { gsz } else { mt };
            let r = search_synonym::expand_query(tid, mt);
            let post = if exp { r.rc == 0 && r.total_terms == wt && r.added_synonyms == (wt - 1) } else { r.rc > 0 && r.total_terms == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
