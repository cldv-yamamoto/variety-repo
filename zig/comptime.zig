const std = @import("std");

fn fib(comptime n: u32) u64 {
    return if (n < 2) n else fib(n - 1) + fib(n - 2);
}

pub fn main() void {
    const value = comptime fib(20);
    std.debug.print("fib(20) = {d} (コンパイル時に計算)\n", .{value});
}
