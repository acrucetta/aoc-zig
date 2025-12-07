const std = @import("std");
const utils = @import("utils");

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

// A rotation starts with an L or R which indicates whether the
// rotation should be to the left (toward lower numbers) or to the right (toward higher numbers).
// Then, the rotation has a distance value which indicates how many clicks the dial should be rotated
// in that direction.
// The dial starts by pointing at 50.
// The actual password is the number of times the dial is left pointing at 0
// after any rotation in the sequence.

fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    var lines = utils.iterLines(input);
    var res: u64 = 0;
    var loc: i64 = 50;
    while (lines.next()) |line| {
        const direction = line[0];
        const number_str = line[1..];
        const clicks = try utils.parseInt(number_str);
        switch (direction) {
            'L' => {
                loc -= clicks;
                loc = @mod(loc, 100);
            },
            'R' => {
                loc += clicks;
                loc = @mod(loc, 100);
            },
            else => {},
        }
        if (loc == 0) {
            res += 1;
        }
    }
    return res;
}

fn solvePart2(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    var lines = utils.iterLines(input);
    var res: u64 = 0;
    var pos: i64 = 50;
    while (lines.next()) |line| {
        std.debug.print("\nCurrent location: {d}\n", .{pos});
        const direction = line[0];
        const number_str = line[1..];
        const clicks = try utils.parseInt(number_str);
        std.debug.print("Clicks: {d}; Direction: {c}\n", .{ clicks, direction });
        switch (direction) {
            'L' => {
                const new_pos = pos - clicks;
                const zeros: i64 = @divFloor(new_pos, 100) - @divFloor(pos, 100);
                pos = @mod(new_pos, 100);
                res += @intCast(@abs(zeros));
            },
            'R' => {
                const new_pos = pos + clicks;
                const zeros: i64 = @divFloor(new_pos, 100) - @divFloor(pos, 100);
                pos = @mod(new_pos, 100);
                res += @intCast(@abs(zeros));
            },
            else => {},
        }
    }
    return res;
}

test "part 1 example" {
    const input = @embedFile("test_inputs/day01_test.txt");
    const result = try solvePart1(std.testing.allocator, input);
    try std.testing.expectEqual(@as(u64, 3), result);
}

test "part 2 example" {
    const input = @embedFile("test_inputs/day01_test.txt");
    const result = try solvePart2(std.testing.allocator, input);
    try std.testing.expectEqual(@as(u64, 6), result);
}
