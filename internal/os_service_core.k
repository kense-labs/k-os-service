namespace os_service_core;

import std;

// 1=stopped, 2=starting, 3=running, 4=failed
inline fn state_healthy(st: i64) -> bool {
    return st == 3;
}
