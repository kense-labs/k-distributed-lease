import std;
import distributed_lease from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 72 { let node = i / 24; let id = i / 8 % 3; let now = if (i & 1) == 0 { 4 } else { 5 };
        var l = distributed_lease::Lease { node, 2, 5, 1, 1 }; let ok = distributed_lease::renew_lease(l, id, if (i & 2) == 0 { 2 } else { 1 }, if (i & 4) == 0 { 2 } else { 1 }, now, 6);
        law(i, node == id && i % 8 == 0, ok, if ok { l.until == 10 && l.seq == 2 } else { l.until == 5 && l.last == 1 && l.seq == 1 }); }
}
