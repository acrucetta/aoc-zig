const std = @import("std");
const utils = @import("utils");
const DAY = 4;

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
    var lines = utils.iterLines(input);
    var grid = std.array_list.Managed([]const u8).init(allocator);
    defer grid.deinit();
    while (lines.next()) |line| {
        try grid.append(line);
    }
    std.debug.print("Height: {d}, Width: {d}\n", .{ grid.items.len, grid.items[0].len });
    var forklift_count: u64 = 0;
    for (grid.items, 0..) |row, r| {
        for (row, 0..) |val, c| {
            // For each neighbor in utils.neighbor
            // Check if it's a toilet paper "@"
            // If we have less than 4, we count that forklift.
            if (val == '@') {
                var neighbor_count: u64 = 0;
                for (utils.neighbors) |neighbor| {
                    const nr = @as(i32, @intCast(r)) + neighbor[0];
                    const nc = @as(i32, @intCast(c)) + neighbor[1];
                    if (nr >= 0 and nr < grid.items.len and nc >= 0 and nc < grid.items[0].len) {
                        if (grid.items[@intCast(nr)][@intCast(nc)] == '@') {
                            neighbor_count += 1;
                        }
                    }
                }
                if (neighbor_count < 4) {
                    forklift_count += 1;
                }
            }
        }
    }
    return forklift_count;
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
