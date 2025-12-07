const std = @import("std");

// 8 neighbors in a 2d grid.
pub const neighbors = [8][2]i32{
    .{ -1, -1 },
    .{ -1, 0 },
    .{ -1, 1 },
    .{ 0, -1 },
    .{ 0, 1 },
    .{ 1, -1 },
    .{ 1, 0 },
    .{ 1, 1 },
};

// Example: A simple line iterator helper
pub fn iterLines(input: []const u8) std.mem.TokenIterator(u8, .scalar) {
    return std.mem.tokenizeScalar(u8, input, '\n');
}

pub fn parseInt(v: []const u8) !i64 {
    return std.fmt.parseInt(i64, v, 10);
}
