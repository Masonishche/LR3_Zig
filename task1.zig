const std = @import("std");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer {
        // deinit() перевіряє, чи вся пам'ять звільнена
        if (gpa.deinit() == .leak) std.debug.print("Виявлено витік пам'яті!\n", .{});
    }
    const allocator = gpa.allocator();

    const n: usize = 10;
    const arr = try allocator.alloc(i32, n);
    // defer allocator.free(arr);   // ВИПРАВЛЕННЯ: розкоментуйте цей рядок

    var sum: i64 = 0;
    for (arr, 0..) |*x, i| {
        x.* = @intCast(i * i);
        sum += x.*;
    }
    std.debug.print("Сума квадратів 0..{d} = {d}\n", .{ n - 1, sum });
}
