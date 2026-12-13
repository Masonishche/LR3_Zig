const std = @import("std");

// Рахує символ c у зрізі; зріз знає свою довжину
fn countChar(s: []const u8, c: u8) usize {
    var cnt: usize = 0;
    for (s) |ch| {
        if (ch == c) cnt += 1;
    }
    return cnt;
}

pub fn main() void {
    const text = "hello, world"; // 12 символів
    std.debug.print("'l' у \"{s}\": {d}\n", .{ text[0..5], countChar(text[0..5], 'l') });
    std.debug.print("'l' у \"{s}\": {d}\n", .{ text[7..12], countChar(text[7..12], 'l') });

    // Вихід за межі: кінець зрізу 107, а довжина рядка 12
    var end: usize = 107;
    _ = &end; // значення відоме лише під час виконання
    std.debug.print("За межами рядка: {d}\n", .{countChar(text[7..end], 'l')});
}
