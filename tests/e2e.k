import std;
import os_service from "..";

fn main() {
    let ok = os_service::service_status(true, true, 3);
    assert(ok.ok && ok.healthy && ok.state == 3);
    let deny = os_service::service_status(true, false, 3);
    assert(!deny.ok && deny.rc == 2);
    assert(os_service::service_diagnostic(deny.rc) == "permission denied querying service");
    assert(!os_service::service_status(false, true, 3).ok);
    print("E2E OK");
}
