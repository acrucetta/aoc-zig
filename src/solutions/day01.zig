const std = @import("std");

pub fn solve(allocator: std.mem.Allocator) !void {
    // Read your input file
    const file = try std.fs.cwd().openFile("inputs/day01.txt", .{});
    defer file.close();

    const input = try file.readToEndAlloc(allocator, 1024 * 1024);
    defer allocator.free(input);

    // Solve parts
    const part1 = try solvePart1(allocator, input);
    const part2 = try solvePart2(allocator, input);

    std.debug.print("Day 1\n", .{});
    std.debug.print("Part 1: {d}\n", .{part1});
    std.debug.print("Part 2: {d}\n", .{part2});
}

fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !i64 {
    _ = allocator;
    _ = input;

    // Your solution here
    return 0;
}

fn solvePart2(allocator: std.mem.Allocator, input: []const u8) !i64 {
    _ = allocator;
    _ = input;

    // Your solution here
    return 0;
}

test "part 1 example" {
    const input = "example input";
    const result = try solvePart1(std.testing.allocator, input);
    try std.testing.expectEqual(@as(i64, 0), result);
}
