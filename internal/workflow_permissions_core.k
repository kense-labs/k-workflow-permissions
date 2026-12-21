namespace workflow_permissions_core;

import std;

inline fn valid_perm(lvl: i64) -> bool {
    return lvl >= 0 && lvl <= 2;
}
