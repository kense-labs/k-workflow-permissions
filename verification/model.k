import std;
import workflow_permissions from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for req in 0..3 {
        for ceil in 0..3 {
            for fk_i in 0..2 {
                let fk = fk_i == 1;
                let ec = if fk && ceil > 1 { 1 } else { ceil };
                let exp = req <= ec;
                let r = workflow_permissions::resolve_permissions(req, ceil, fk);
                let post = if exp { r.rc == 0 && r.granted == req && r.granted <= ec } else { r.rc == 2 && r.granted == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
