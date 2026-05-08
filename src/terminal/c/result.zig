const std = @import("std");

/// C: GhosttyResult
pub const Result = enum(c_int) {
    success = 0,
    out_of_memory = -1,
    invalid_value = -2,
    out_of_space = -3,
    no_value = -4,
};

pub fn discardingCountToUsize(count: u64) usize {
    return std.math.cast(usize, count) orelse std.math.maxInt(usize);
}
