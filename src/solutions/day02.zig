const std = @import("std");
const utils = @import("utils");
const print = std.debug.print;

pub fn solve(allocator: std.mem.Allocator) !void {
    // Read your input file
    const file = try std.fs.cwd().openFile("inputs/day02.txt", .{});
    defer file.close();

    const input = try file.readToEndAlloc(allocator, 1024 * 1024);
    defer allocator.free(input);

    // Solve parts
    const part1 = try solvePart1(allocator, input);
    const part2 = try solvePart2(allocator, input);

    print("Day 1\n", .{});
    print("Part 1: {d}\n", .{part1});
    print("Part 2: {d}\n", .{part2});
}

/// The ranges are separated by commas (,); each range gives its first ID and last ID separated by a dash (-).
/// We want to find which sequence of IDs is repeated twice. e.g., 55 -> 5 twice; 6464 -> 64 twice.
///
/// None would have leading zeroes. 0101 isn't an ID, and 101 is a valid ID.
///
/// Algorithm:
/// - We have to split each line by commas, then split each one by a "-"
/// - After we do that, we need to define an algorithm to know where is the mirror image.
/// It's a common algorithm, we can go and iterate over chars, then expand as we go
/// from the middle out.
///
/// Some conditions:
/// - It has to be an even number
/// - We start from the middle, and compare indices out until we hit the end.
/// - It's sort of a sliding window problem.
fn countInvalidIdsPart1(sequence: []const u8) !u64 {
    var ids = std.mem.tokenizeAny(u8, sequence, "-");
    var sum: u64 = 0;
    const first_id = try std.fmt.parseInt(u64, ids.next().?, 10);
    const last_id = try std.fmt.parseInt(u64, ids.next().?, 10);
    print("Ranging from {d} to {d}\n", .{ first_id, last_id });

    var buf: [32]u8 = undefined;
    for (first_id..last_id + 1) |i| {
        const id_str = try std.fmt.bufPrint(&buf, "{d}", .{i});
        if (id_str.len % 2 != 0) continue;
        const mid = id_str.len / 2;
        const left = id_str[0..mid];
        const right = id_str[mid..];
        if (std.mem.eql(u8, left, right)) {
            sum += i;
        }
    }
    print("sum: {d}\n", .{sum});
    return sum;
}

fn hasRepeatedPattern(id_str: []const u8) bool {
    const len = id_str.len;
    for (1..len) |pattern_len| {
        if (len % pattern_len != 0) continue; // Skip non-divisors

        const pattern = id_str[0..pattern_len];
        var matches = true;

        // Check if the entire string is this pattern repeated
        var pos: usize = pattern_len;
        while (pos < len) : (pos += pattern_len) {
            if (!std.mem.eql(u8, pattern, id_str[pos .. pos + pattern_len])) {
                matches = false;
                break;
            }
        }

        if (matches) return true;
    }
    return false;
}

fn countInvalidIdsPart2(sequence: []const u8) !u64 {
    var ids = std.mem.tokenizeAny(u8, sequence, "-");
    var sum: u64 = 0;
    const first_id = try std.fmt.parseInt(u64, ids.next().?, 10);
    const last_id = try std.fmt.parseInt(u64, ids.next().?, 10);
    print("Ranging from {d} to {d}\n", .{ first_id, last_id });

    var buf: [32]u8 = undefined;
    for (first_id..last_id + 1) |i| {
        const id_str = try std.fmt.bufPrint(&buf, "{d}", .{i});
        if (hasRepeatedPattern(id_str)) {
            sum += i;
        }
    }
    print("sum: {d}\n", .{sum});
    return sum;
}

fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    var res: u64 = 0;
    var sequences = std.mem.tokenizeAny(u8, input, ",");
    while (sequences.next()) |sequence| {
        res += try countInvalidIdsPart1(sequence);
    }
    return res;
}

fn solvePart2(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    var res: u64 = 0;
    var sequences = std.mem.tokenizeAny(u8, input, ",");
    while (sequences.next()) |sequence| {
        res += try countInvalidIdsPart2(sequence);
    }
    return res;
}

test "part 1 example" {
    const input = @embedFile("test_inputs/day02_test.txt");
    const result = try solvePart1(std.testing.allocator, input);
    try std.testing.expectEqual(@as(u64, 3), result);
}

test "part 2 example" {
    const input = @embedFile("test_inputs/day02_test.txt");
    const result = try solvePart2(std.testing.allocator, input);
    try std.testing.expectEqual(@as(u64, 6), result);
}
