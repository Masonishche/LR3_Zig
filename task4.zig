const std = @import("std");

fn max(comptime T: type, a: T, b: T) T {
    // Перевірка на етапі компіляції: дозволені лише числові типи
    comptime {
        switch (@typeInfo(T)) {
            .int, .float, .comptime_int, .comptime_float => {},
            else => @compileError("max: потрібен числовий тип, отримано " ++ @typeName(T)),
        }
    }
    return if (a > b) a else b;
}

// Аналог i++ : повертає старе значення і збільшує змінну
fn postInc(p: *i32) i32 {
    const old = p.*;
    p.* += 1;
    return old;
}

pub fn main() void {
    var i: i32 = 5;
    var j: i32 = 3;
    const m = max(i32, postInc(&i), postInc(&j));
    std.debug.print("max(i++, j++) = {d}, i = {d}, j = {d}\n", .{ m, i, j });

    std.debug.print("max(f64, 2.5, 3.7) = {d}\n", .{max(f64, 2.5, 3.7)});
    std.debug.print("max(u8, 200, 100) = {d}\n", .{max(u8, 200, 100)});

    // програма НЕ скомпілюється:
    // _ = max(i32, 1, 2.5);      // 2.5 не можна перетворити в i32
    // _ = max(bool, true, false); // @compileError: потрібен числовий тип
}
