# Advent of Code - Zig

## Structure
```
src/solutions/   - Put your solution files here (day01.zig, day02.zig, etc.)
inputs/          - Put your input files here (day01.txt, day02.txt, etc.)
```

## Usage

Run a specific day:
```bash
zig build run -- 1
```

Test a day:
```bash
zig test src/solutions/day01.zig
```

## Adding a New Day

1. Copy `src/solutions/day01.zig` to `day02.zig` (or whatever day)
2. Add your input to `inputs/day02.txt`
3. Import it in `src/main.zig`:
   ```zig
   const day02 = @import("solutions/day02.zig");
   ```
4. Add a case in the switch statement:
   ```zig
   2 => try day02.solve(allocator),
   ```

