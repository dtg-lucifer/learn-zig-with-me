const print = @import("std").debug.print;
const mem = @import("std").mem; // will be used to compare bytes

pub fn main() void {
    const bytes = "hello";

    print("Type of a string >>> {}\n", .{@TypeOf(bytes)}); // *const [5:0]u8
    print("Length of the string >>> {d}\n", .{bytes.len}); // 5
    print("2nd character of the string >>> {c}\n", .{bytes[1]}); // 'e'
    print("6th (\\0) character of the string >>> {d}\n", .{bytes[5]}); // 0
    print("Comparing the ASCII value with it's HEX code >>> {}\n", .{'e' == '\x65'}); // true
    print("Printing out utf-8 values >>> {d}\n", .{'\u{1f4a9}'}); // 128169
    print("Printing emoji's utf-8 value >>> {d}\n", .{'💯'}); // 128175
    print("Printint out the emoji itself >>> {u}\n", .{'⚡'});
    print("Comparing the whole string with a hex embedded string >>> {}\n", .{mem.eql(u8, "hello", "h\x65llo")}); // true
    print("Comparing emoji to it's hex value >>> {}\n", .{mem.eql(u8, "💯", "\xf0\x9f\x92\xaf")}); // also true

    const invalid_utf8 = "\xff\xfe"; // non-UTF-8 strings are possible with \xNN notation.

    print("Indexing a byte string will return individual bytes >>> 0x{x}\n", .{invalid_utf8[1]}); // indexing them returns individual bytes...

    print("Indexing non-ascii characters in parts will result returning each bytes instead >>> 0x{x}\n", .{"💯"[1]}); // ...as does indexing part-way through non-ASCII characters
    const hello_world_in_c =
        \\#include <stdio.h>
        \\
        \\int main(int argc, char **argv) {
        \\    printf("hello world\n");
        \\    return 0;
        \\}
    ;
    print("A multi-line string literal with C code >>>\n{s}\n", .{hello_world_in_c});
}
