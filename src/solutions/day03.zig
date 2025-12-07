const std = @import("std");
const utils = @import("utils");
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

fn getJoltagePair(line: []const u8) !u64 {
    std.debug.print("Line: {s}\n", .{line});
    var max_joltage: u64 = 0;
    for (line, 0..) |c1, i| {
        const num = c1 - '0';
        for (line[i + 1 ..]) |c2| {
            const num2 = c2 - '0';
            const joltage = num * 10 + num2;
            if (joltage > max_joltage) {
                max_joltage = joltage;
            }
        }
    }
    return max_joltage;
}

/// Now we need to get twelve.
///
/// We will have adjusting windows based on how many digits we
/// have left.
///
/// We start with a n-12 window. As we pick the max
/// in each window, we move, and reduce the next window
/// until we have to pick every digit after.
fn getJoltageTwelve(line: []const u8) !u64 {
    std.debug.print("Line: {s}\n", .{line});
    var max_joltage: u64 = 0;
    for (line, 0..) |c1, i| {
        const num = c1 - '0';
        for (line[i + 1 ..]) |c2| {
            const num2 = c2 - '0';
            const joltage = num * 10 + num2;
            if (joltage > max_joltage) {
                max_joltage = joltage;
            }
        }
    }
    return max_joltage;
}

/// We want to find the max joltage we can get by turning on two banks.
/// Then we will add up all the joltages.
///
/// 987654321111111
///
/// Approach 1:
/// - Split into lines.
/// - Make a string, split into tokens.
/// - Find the largest index, then find the second
/// largest index. Add up.
fn solvePart1(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    var lines = utils.iterLines(input);
    var res: u64 = 0;
    while (lines.next()) |line| {
        res += try getJoltagePair(line);
    }
    return res;
}

/// For part 2, we want to remove rolls, and after each round.
/// We re-run the algorithm after removing the rolls we were
/// able to remove in the first round.
fn solvePart2(allocator: std.mem.Allocator, input: []const u8) !u64 {
    _ = allocator;
    var lines = utils.iterLines(input);
    var res: u64 = 0;
    while (lines.next()) |line| {
        res += try getJoltagePair(line);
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
