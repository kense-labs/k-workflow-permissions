namespace workflow_permissions;

import std;
import .internal.workflow_permissions_core;

// level: 0=none, 1=read, 2=write
struct PermDecision {
    ok:      bool = false,
    rc:      i64  = 0,
    granted: i64  = 0,
}

inline fn permissions_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_permission_level"; }
    if rc == 2 { return "requested_permission_exceeds_policy"; }
    return "unknown_error";
}

inline fn resolve_permissions(req_level: i64, repo_ceiling: i64, is_fork: bool) -> PermDecision {
    if !workflow_permissions_core::valid_perm(req_level) || !workflow_permissions_core::valid_perm(repo_ceiling) {
        return PermDecision { ok: false, rc: 1, granted: 0 };
    }
    let effective_ceil = if is_fork && repo_ceiling > 1 { 1 } else { repo_ceiling };
    if req_level > effective_ceil {
        return PermDecision { ok: false, rc: 2, granted: 0 };
    }
    return PermDecision { ok: true, rc: 0, granted: req_level };
}
