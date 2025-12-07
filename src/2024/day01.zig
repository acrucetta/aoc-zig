const std = @import("std");
const utils = @import("utils");

pub fn solve(allocator: std.mem.Allocator) !void {
    // Read your input file
    const file = try std.fs.cwd().openFile("inputs/day02.txt", .{});
    defer file.close();

    const input = try file.readToEndAlloc(allocator, 1024 * 1024);
    defer allocator.free(input);

    // Solve parts
    const part1 = try solvePart1(allocator, input);
    const part2 = try solvePart2(allocator, input);

    std.debug.print("Day 2\n", .{});
    std.debug.print("Part 1: {d}\n", .{part1});
    std.debug.print("Part 2: {d}\n", .{part2});
}

fn isSafe(nums: []const u8) bool {
    _ = (nums[1] - nums[0]) > 0;
    for (1..nums.len - 1) |i| {
        const diff = @abs(nums[i] - nums[i - 1]);
        if (diff < 1 or diff > 3) {
            return false;
        }
    }
    return true;
}

fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !i64 {
    _ = allocator;
    var lines = utils.iterLines(input);
    var safe: u32 = 0;
    while (lines.next()) |line| {
        if (isSafe(line)) {
            safe += 1;
        }
    }
    return safe;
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
    try std.testing.expectEqual(@as(i64, 11), result);
}

test "part 2 example" {
    const input = "example input";
    const result = try solvePart1(std.testing.allocator, input);
    try std.testing.expectEqual(@as(i64, 11), result);
}
