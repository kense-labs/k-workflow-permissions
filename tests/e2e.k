import std;
import workflow_permissions from "..";

fn main() {
    let ok = workflow_permissions::resolve_permissions(2, 2, false);
    assert(ok.ok && ok.granted == 2);

    let fork_w = workflow_permissions::resolve_permissions(2, 2, true);
    assert(!fork_w.ok && fork_w.rc == 2);
    assert(workflow_permissions::permissions_diagnostic(fork_w.rc) == "requested_permission_exceeds_policy");

    let fork_r = workflow_permissions::resolve_permissions(1, 2, true);
    assert(fork_r.ok && fork_r.granted == 1);
    assert(workflow_permissions::permissions_diagnostic(99) == "unknown_error");
    let e1 = workflow_permissions::resolve_permissions(9, 2, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
