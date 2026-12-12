import std;
import http_pool from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));

    var conn = http_pool::Connection { c, "local", .. }; for i in 2 { let ticket = http_pool::lease_connection(conn, "local");
        assert(ticket == i + 1 && net::write(c, "GET / HTTP/1.1\r\nHost: local\r\n\r\n") > 0);
        var req: u8[>..] = []; assert(net::read(peer, req, 512) > 0 && net::write(peer, "HTTP/1.1 204 No Content\r\n\r\n") > 0);
        var b: u8[>..] = []; assert(net::read(c, b, 512) > 0 && http_pool::release(conn, ticket, true, i == 1)); }
    assert(http_pool::lease_connection(conn, "local") == 0);
    print("E2E OK");
}
