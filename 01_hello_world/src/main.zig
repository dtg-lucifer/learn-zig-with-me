const std = @import("std");
const values_mod = @import("values.zig");

pub fn main() !void {
    std.debug.print("Hello, world!\n", .{});

    values_mod.values();
}
