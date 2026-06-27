const std = @import("std");

extern "c" fn aiGetBranchName() [*c]const u8;
extern "c" fn aiGetErrorString() [*c]const u8;
extern "c" fn aiImportFile(
    pFile: [*c]const u8,
    pFlags: c_uint,
) ?*const aiScene;
extern "c" fn aiGetLegalString() [*c]const u8;
extern "c" fn aiGetVersionMajor() c_uint;
extern "c" fn aiGetVersionMinor() c_uint;
extern "c" fn aiGetVersionPatch() c_uint;
extern "c" fn aiReleaseImport(scene: ?*const aiScene) void;

const aiProcess_Triangulate: c_uint = 0x8;
const aiProcess_GenNormals: c_uint = 0x20;
const aiProcess_ValidateDataStructure: c_uint = 0x400;

const aiVector3D = extern struct {
    x: f32,
    y: f32,
    z: f32,
};

const aiFace = extern struct {
    mNumIndices: c_uint,
    mIndices: [*c]c_uint,
};

const aiMesh = extern struct {
    mPrimitiveTypes: c_uint,
    mNumVertices: c_uint,
    mNumFaces: c_uint,
    mVertices: [*c]aiVector3D,
    mNormals: [*c]aiVector3D,
    mTangents: [*c]aiVector3D,
    mBitangents: [*c]aiVector3D,
    _pad_to_faces: [160]u8,
    mFaces: [*c]aiFace,
};

const aiScene = extern struct {
    mFlags: c_uint,
    mRootNode: ?*anyopaque,
    mNumMeshes: c_uint,
    mMeshes: [*c][*c]aiMesh,
};

test "assimp version" {
    try std.testing.expectEqual(6, aiGetVersionMajor());
    try std.testing.expectEqual(0, aiGetVersionMinor());
    try std.testing.expectEqual(5, aiGetVersionPatch());
}

test "load model and process meshes" {
    const model_path = "zig-pkg/N-V-__8AACI1agiq-JJtHIb-h7Td-FFZ-HgD1WOpv1g_Vl3w/test/models/glTF/BoxTextured-glTF/BoxTextured.gltf";

    const flags = aiProcess_Triangulate | aiProcess_GenNormals | aiProcess_ValidateDataStructure;
    const scene = aiImportFile(model_path, flags) orelse {
        const err = std.mem.sliceTo(aiGetErrorString(), 0);
        std.debug.print("aiImportFile failed: {s}\n", .{err});
        return error.ImportFailed;
    };
    defer aiReleaseImport(scene);
}
