import std;
import distributed_lease from "..";

fn main() {
    var l = distributed_lease::Lease { .. }; assert(distributed_lease::acquire(l, 1, 0, 5) && !distributed_lease::acquire(l, 2, 1, 5));
    assert(distributed_lease::renew_lease(l, 1, 1, 1, 4, 5) && !distributed_lease::renew_lease(l, 1, 1, 1, 5, 5));
    assert(distributed_lease::acquire(l, 2, 9, 5) && !distributed_lease::renew_lease(l, 1, 1, 2, 10, 8) && l.owner == 2);
    print("E2E OK");
}
