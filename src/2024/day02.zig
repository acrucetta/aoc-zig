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

fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !i64 {
    var list1 = std.array_list.Managed(i32).init(allocator);
    var list2 = std.array_list.Managed(i32).init(allocator);
    defer list1.deinit();
    defer list2.deinit();

    var lines = utils.iterLines(input);
    while (lines.next()) |line| {
        var nums = std.mem.tokenizeAny(u8, line, " ");

        // Option 1
        // if (nums.next()) |n1_str| {
        //     const n1 = try std.fmt.parseInt(i32, n1_str, 10);
        //     try list1.append(n1);
        // }
        // Option 2
        const n1 = try std.fmt.parseInt(i32, nums.next().?, 10);
        const n2 = try std.fmt.parseInt(i32, nums.next().?, 10);
        try list1.append(n1);
        try list2.append(n2);
    }

    std.debug.print("List 1 length {d}\n", .{list1.items.len});
    std.debug.print("List 2 length {d}\n", .{list2.items.len});

    std.mem.sort(i32, list1.items, {}, std.sort.asc(i32));
    std.mem.sort(i32, list2.items, {}, std.sort.asc(i32));

    var sum: u32 = 0;
    for (list1.items, list2.items) |v1, v2| {
        sum += @abs(v2 - v1);
    }
    return sum;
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
