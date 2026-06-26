const std = @import("std");

extern "c" fn aiGetLegalString() [*c]const u8;
extern "c" fn aiGetVersionMajor() c_uint;
extern "c" fn aiGetVersionMinor() c_uint;
extern "c" fn aiGetVersionPatch() c_uint;
extern "c" fn aiGetBranchName() [*c]const u8;

test "assimp version" {
    try std.testing.expectEqual(6, aiGetVersionMajor());
    try std.testing.expectEqual(0, aiGetVersionMinor());
    try std.testing.expectEqual(5, aiGetVersionPatch());
}
