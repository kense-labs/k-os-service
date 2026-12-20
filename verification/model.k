import std;
import os_service from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mgr in 0..2 {
        for perm in 0..2 {
            for st in 0..6 {
                let exp = mgr == 1 && perm == 1 && st >= 1 && st <= 4;
                let r = os_service::service_status(mgr == 1, perm == 1, st);
                let post = if exp { r.rc == 0 && r.state == st && r.healthy == (st == 3) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
