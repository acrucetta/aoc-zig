const std = @import("std");
const utils = @import("utils");
const print = std.debug.print;
const DAY = 5;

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

const Range = struct {
    first: u64,
    last: u64,

    fn contains(self: Range, id: u64) bool {
        return id >= self.first and id <= self.last;
    }

    fn lessThan(context: void, a: Range, b: Range) bool {
        _ = context; // unused
        return a.first < b.first;
    }
};

///
/// Fresh Ingredient ID Ranges: 3-5, 10-14, 16-20 (inclusive)
/// Available Ingredient IDs: 1, 5, 8, 11, 17, 32
///
/// Find how many ingredient IDs are fresh.
///
/// Parse, and iterate each ID.
fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !u64 {
    var parts = std.mem.splitSequence(u8, input, "\n\n");
    var fresh_ids = std.array_list.Managed(Range).init(allocator);
    defer fresh_ids.deinit();

    if (parts.next()) |ranges_section| {
        var ranges = std.mem.tokenizeScalar(u8, ranges_section, '\n');
        while (ranges.next()) |range| {
            var ids = std.mem.tokenizeAny(u8, range, "-");
            const first_id = try std.fmt.parseInt(u64, ids.next().?, 10);
            const last_id = try std.fmt.parseInt(u64, ids.next().?, 10);
            try fresh_ids.append(Range{ .first = first_id, .last = last_id });
        }
    }

    var res: u64 = 0;
    if (parts.next()) |ingredients_section| {
        var ingredients = std.mem.tokenizeScalar(u8, ingredients_section, '\n');
        while (ingredients.next()) |id| {
            const id_int = try std.fmt.parseInt(u64, id, 10);
            for (fresh_ids.items) |range| {
                if (range.contains(id_int)) {
                    res += 1;
                    break;
                }
            }
        }
    }
    return res;
}

fn solvePart2(allocator: std.mem.Allocator, input: []const u8) !u64 {
    var parts = std.mem.splitSequence(u8, input, "\n\n");
    var fresh_ids = std.array_list.Managed(Range).init(allocator);
    defer fresh_ids.deinit();

    if (parts.next()) |ranges_section| {
        var ranges = std.mem.tokenizeScalar(u8, ranges_section, '\n');
        while (ranges.next()) |range| {
            var ids = std.mem.tokenizeAny(u8, range, "-");
            const first_id = try std.fmt.parseInt(u64, ids.next().?, 10);
            const last_id = try std.fmt.parseInt(u64, ids.next().?, 10);
            try fresh_ids.append(Range{ .first = first_id, .last = last_id });
        }
    }

    // Now we just calculate the number of unique IDs in each range.
    // There might be some duplicates, so we need to use a set.
    // A key issue is that we don't want to iterate over the range.
    // Ideally, we get the difference between the first and last id.
    // But we need to not consider the duplicates.
    // This is a basic interval problem in which we want to consolidate the ranges.
    // We can use a sweep line algorithm to solve this.
    std.mem.sort(Range, fresh_ids.items, {}, Range.lessThan);
    var cleaned_ids = std.array_list.Managed(Range).init(allocator);
    defer cleaned_ids.deinit();
    var current_range: Range = fresh_ids.items[0];
    for (fresh_ids.items) |range| {
        if (range.first <= current_range.last) {
            current_range.last = @max(current_range.last, range.last);
        } else {
            try cleaned_ids.append(current_range);
            current_range = range;
        }
    }
    try cleaned_ids.append(current_range);

    // Now we can calculate the number of unique IDs in each range.
    var res: u64 = 0;
    for (cleaned_ids.items) |range| {
        res += range.last - range.first + 1;
    }
    return res;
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
