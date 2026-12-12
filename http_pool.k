namespace http_pool;

import std;

struct Connection { id: i64, origin: u8[..255], busy: bool = false, valid: bool = true, epoch: i64 = 0 }
fn lease_connection(c: Connection&, origin: const u8[:]) -> i64 {
    if c.busy || !c.valid || c.id <= 0 || origin.len == 0 || c.origin[..] != origin || c.epoch == 9223372036854775807 { return 0; }
    c.busy = true; c.epoch += 1; return c.epoch;
}
fn release(c: Connection&, ticket: i64, consumed: bool, closing: bool) -> bool {
    if !c.busy || ticket != c.epoch { return false; } c.busy = false;
    if !consumed || closing { c.valid = false; } return true;
}
