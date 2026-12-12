import std;
import http_pool from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 8 { var c = http_pool::Connection { 1, "a", .. }; let t = http_pool::lease_connection(c, "a");
        let first = http_pool::release(c, t, (i & 1) != 0, (i & 2) != 0); let twice = http_pool::release(c, t, true, false);
        let next = http_pool::lease_connection(c, if i >= 4 { "b" } else { "a" });
        law(i, i == 1, next > 0, first && !twice && c.busy == (next > 0)); }
}
