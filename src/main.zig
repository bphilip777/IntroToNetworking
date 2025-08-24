const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    // new way
    const allo = std.heap.page_allocator;
    const file = try std.fs.cwd().openFile("src/messages.txt", .{});
    defer file.close();

    var reader = file.reader();

    const contents = try reader.readAllAlloc(allo, std.math.maxInt(usize));
    defer allo.free(contents);

    try std.io.getStdOut().writer().print("File contents: {s}\n", .{contents});
}

fn bufferedReader() void {
    // var file = try std.fs.cwd().openFile("messages.txt", .{});
    // defer file.close();
    //
    // var buf_reader = std.io.bufferedReader(file.reader());
    // var in_stream = buf_reader.reader();
    //
    // var buffer: [1024]u8 = undefined;
    // while (try in_stream.readUntilDelimiterOfEof(&buffer, '\n')) |raw_line| {
    //     const line = std.mem.trimRight(u8, raw_line, "\r\n");
    //     print("{s}\n", .{line});
    // }
}

