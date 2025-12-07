const std = @import("std");
const utils = @import("utils");
const print = std.debug.print;
const DAY = 3;

pub fn solve(allocator: std.mem.Allocator) !void {
    // Read your input file
    const file_name = try std.fmt.allocPrint(allocator, "inputs/day{d:02}.txt", .{DAY});
    defer allocator.free(file_name);

    const file = try std.fs.cwd().openFile(file_name, .{});
    defer file.close();

    const input = try file.readToEndAlloc(allocator, 1024 * 1024);
    defer allocator.free(input);

    // Solve parts
    const part1 = try solvePart1(allocator, input);
    const part2 = try solvePart2(allocator, input);

    std.debug.print("Day {d}\n", .{DAY});
    std.debug.print("Part 1: {d}\n", .{part1});
    std.debug.print("Part 2: {d}\n", .{part2});
}

fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    _ = input;
    return 0;
}

fn solvePart2(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    _ = input;
    return 0;
}

test "part 1 example" {
    const file_name = try std.fmt.allocPrint(std.testing.allocator, "test_inputs/day{d:02}.txt", .{DAY});
    defer std.testing.allocator.free(file_name);
    const input = @embedFile(file_name);
    const result = try solvePart1(std.testing.allocator, input);
    try std.testing.expectEqual(@as(u64, 3), result);
}

test "part 2 example" {
    const file_name = try std.fmt.allocPrint(std.testing.allocator, "test_inputs/day{d:02}.txt", .{DAY});
    defer std.testing.allocator.free(file_name);
    const input = @embedFile(file_name);
    const result = try solvePart2(std.testing.allocator, input);
    try std.testing.expectEqual(@as(u64, 6), result);
}
