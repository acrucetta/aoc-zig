const std = @import("std");

// Import your solutions here
const day01 = @import("solutions/day01.zig");
const day02 = @import("solutions/day02.zig");
const day03 = @import("solutions/day03.zig");
const day04 = @import("solutions/day04.zig");
const day05 = @import("solutions/day05.zig");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len < 2) {
        std.debug.print("Usage: {s} <day>\n", .{args[0]});
        std.debug.print("Example: {s} 1\n", .{args[0]});
        return;
    }

    const day = try std.fmt.parseInt(u32, args[1], 10);

    switch (day) {
        1 => try day01.solve(allocator),
        2 => try day02.solve(allocator),
        3 => try day03.solve(allocator),
        4 => try day04.solve(allocator),
        5 => try day05.solve(allocator),
        else => std.debug.print("Day {d} not implemented yet\n", .{day}),
    }
}
