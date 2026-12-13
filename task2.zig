const std = @import("std");

const MathError = error{ DivisionByZero, Overflow };

fn safeDiv(a: i32, b: i32) MathError!i32 {
    if (b == 0) return MathError.DivisionByZero;
    if (a == std.math.minInt(i32) and b == -1) return MathError.Overflow;
    return @divTrunc(a, b);
}

pub fn main() !void {
    // try: при помилці одразу повертає її з main
    const r = try safeDiv(10, 2);
    std.debug.print("10 / 2 = {d}\n", .{r});

    // catch: обробляємо помилку на місці
    const r2 = safeDiv(10, 0) catch |err| blk: {
        std.debug.print("Помилка: {s}\n", .{@errorName(err)});
        break :blk 0;
    };
    std.debug.print("10 / 0 -> {d}\n", .{r2});

    const r3 = safeDiv(std.math.minInt(i32), -1) catch |err| blk: {
        std.debug.print("Помилка: {s}\n", .{@errorName(err)});
        break :blk 0;
    };
    std.debug.print("minInt / -1 -> {d}\n", .{r3});

    // Розкоментуйте будь-який рядок нижче - програма НЕ скомпілюється:
    // const bad: i32 = safeDiv(10, 0);   // помилка: очікується i32, а отримано MathError!i32
    // safeDiv(10, 0);                    // помилка: error union is discarded
}
