namespace os_service;

import std;
import .internal.os_service_core;

struct ServiceSnapshot {
    ok:      bool = false,
    rc:      i64  = 0,
    state:   i64  = 0,
    healthy: bool = false,
}

inline fn service_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "service manager unavailable"; }
    if rc == 2 { return "permission denied querying service"; }
    return "invalid service state code";
}

inline fn service_status(manager_up: bool, has_perm: bool, raw_state: i64) -> ServiceSnapshot {
    if !manager_up {
        return ServiceSnapshot { ok: false, rc: 1, .. };
    }
    if !has_perm {
        return ServiceSnapshot { ok: false, rc: 2, .. };
    }
    if raw_state < 1 || raw_state > 4 {
        return ServiceSnapshot { ok: false, rc: 3, .. };
    }
    return ServiceSnapshot { ok: true, rc: 0, state: raw_state, healthy: os_service_core::state_healthy(raw_state) };
}
