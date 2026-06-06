const std = @import("std");

const os = std.os;
const print = std.debug.print;
const assert = std.debug.assert;

const ExampleErrorSet = error{
    ExampleErrorVariant,
};

pub fn values() void {
    print("=================================\n", .{});
    print("Basic integer operations:\n\n", .{});

    // integers
    const one_plus_one: i32 = 1 + 1;
    print("1 + 1 = {}\n", .{one_plus_one});

    // floats
    const seven_div_three: f32 = 7.0 / 3.0;
    print("7.0 / 3.0 = {}\n\n", .{seven_div_three});

    print("=================================\n", .{});
    print("Some basic types and values:\n\n", .{});

    // boolean
    print("Boolean values:\n", .{});
    print("{}\n{}\n{}\n\n", .{
        true and false,
        true or false,
        !true,
    });

    // optional
    var optional_value: ?[]const u8 = null;
    assert(optional_value == null);

    print("Optional Type (1)\n", .{});
    print(">>> type: {}\n>>> value: {?s}\n\n", .{
        @TypeOf(optional_value), optional_value,
    });

    optional_value = "hi";
    assert(optional_value != null);

    print("Optional Type (2)\n", .{});
    print(">>> type: {}\n>>> value: {?s}\n\n", .{
        @TypeOf(optional_value), optional_value,
    });

    // error union
    var number_or_error: ExampleErrorSet!i32 = ExampleErrorSet.ExampleErrorVariant;

    print("Union Type (1) \n", .{});
    print(">>> type: {}\n>>> value: {!}\n\n", .{
        @TypeOf(number_or_error),
        number_or_error,
    });

    number_or_error = 1234;

    print("Union Type (1) \n", .{});
    print(">>> type: {}\n>>> value: {!}\n\n", .{
        @TypeOf(number_or_error), number_or_error,
    });
}
