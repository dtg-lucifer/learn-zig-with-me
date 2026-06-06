const print = @import("std").debug.print;
const std = @import("std");

const maxInt = std.math.maxInt;
const minInt = std.math.minInt;

pub fn main() void {
    print("Basic Arithmetic Operators\n\n", .{});

    print("Addition >>> {d}\n", .{1 + 2}); // 3
    print("Subtraction >>> {d}\n", .{5 - 3}); // 2
    print("Multiplication >>> {d}\n", .{4 * 6}); // 24
    print("Division >>> {d}\n", .{10 / 2}); // 5
    print("Remainder >>> {d}\n", .{10 % 3}); // 1

    // Wrap around operators (useful for unsigned integers)
    print("Wrap around addition >>> {d}\n", .{maxInt(i8) +% 1});
    print("Wrap around subtraction >>> {d}\n", .{minInt(i8) -% 1});

    print("\n", .{});

    print("Bitwise Operators\n\n", .{});

    // print("Bitwise AND >>> {b}\n", .{0b1100 & 0b1010}); // 0b1000
    // print("Bitwise OR >>> {b}\n", .{0b1100 | 0b1010}); // 0b1110
    // print("Bitwise XOR >>> {b}\n", .{0b1100 ^ 0b1010}); // 0b0110
    // print("Bitwise NOT >>> {b}\n", .{~0b1100}); // 0b0011 (in a 4-bit context)

    // Zig does not have built-in shift operators, but you can achieve similar results using multiplication and division by powers of 2.

    print("\n", .{});

    print("Logical Operators\n\n", .{});

    print("Logical AND >>> {}\n", .{true and false}); // false
    print("Logical OR >>> {}\n", .{true or false}); // true
    print("Logical NOT >>> {}\n", .{!true}); // false

    print("\n", .{});

    print("Comparison Operators\n\n", .{});

    print("Equal to >>> {}\n", .{5 == 5}); // true
    print("Not equal to >>> {}\n", .{5 != 3}); // true
    print("Greater than >>> {}\n", .{5 > 3}); // true
    print("Less than >>> {}\n", .{5 < 3}); // false
    print("Greater than or equal to >>> {}\n", .{5 >= 5}); // true
    print("Less than or equal to >>> {}\n", .{5 <= 3}); // false
}
