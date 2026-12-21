namespace distributed_lease;

import std;

struct Lease { owner: i64 = -1, epoch: i64 = 0, until: i64 = 0, last: i64 = 0, seq: i64 = 0 }
inline fn acquire(l: Lease&, node: i64, now: i64, ttl: i64) -> bool {
    if now < l.until || node < 0 || ttl <= 0 || ttl > 9223372036854775807 - now || l.epoch == 9223372036854775807 { return false; }
    l = Lease { node, l.epoch + 1, now + ttl, now, 0 }; return true;
}
inline fn renew_lease(l: Lease&, node: i64, epoch: i64, seq: i64, now: i64, ttl: i64) -> bool {
    if now < l.last || now >= l.until || node != l.owner || epoch != l.epoch || seq <= l.seq { return false; }
    if ttl <= 0 || ttl > 9223372036854775807 - now || now + ttl <= l.until { return false; }
    l.last = now; l.until = now + ttl; l.seq = seq; return true;
}
