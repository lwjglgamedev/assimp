const std = @import("std");

pub const aiProcess_CalcTangentSpace: c_uint = 0x1;
pub const aiProcess_JoinIdenticalVertices: c_uint = 0x2;
pub const aiProcess_Triangulate: c_uint = 0x8;
pub const aiProcess_GenNormals: c_uint = 0x20;
pub const aiProcess_GenSmoothNormals: c_uint = 0x40;
pub const aiProcess_PreTransformVertices: c_uint = 0x100;
pub const aiProcess_LimitBoneWeights: c_uint = 0x200;
pub const aiProcess_FixInfacingNormals: c_uint = 0x2000;

pub const aiMatrix4x4 = extern struct {
    a1: f32,
    a2: f32,
    a3: f32,
    a4: f32,
    b1: f32,
    b2: f32,
    b3: f32,
    b4: f32,
    c1: f32,
    c2: f32,
    c3: f32,
    c4: f32,
    d1: f32,
    d2: f32,
    d3: f32,
    d4: f32,
};
pub const aiQuaternion = extern struct { w: f32, x: f32, y: f32, z: f32 };
pub const aiVertexWeight = extern struct { mVertexId: c_uint, mWeight: f32 };
pub const aiBone = extern struct { mName: aiString, mNumWeights: c_uint, mArmature: ?*aiNode, mNode: ?*aiNode, mWeights: [*c]aiVertexWeight, mOffsetMatrix: aiMatrix4x4 };
pub const aiNode = extern struct { mName: aiString, mTransformation: aiMatrix4x4, mParent: ?*aiNode, mNumChildren: c_uint, mChildren: [*c]?*aiNode, mNumMeshes: c_uint, mMeshes: [*c]c_uint };
pub const aiVectorKey = extern struct {
    mTime: f64,
    mValue: aiVector3D,
    mInterpolation: c_uint,
};
pub const aiQuatKey = extern struct {
    mTime: f64,
    mValue: aiQuaternion align(4),
    mInterpolation: c_uint,
};
pub const aiNodeAnim = extern struct { mNodeName: aiString, mNumPositionKeys: c_uint, mPositionKeys: [*c]aiVectorKey, mNumRotationKeys: c_uint, mRotationKeys: [*c]aiQuatKey, mNumScalingKeys: c_uint, mScalingKeys: [*c]aiVectorKey, mPreState: aiAnimBehaviour, mPostState: aiAnimBehaviour };
pub const aiAnimation = extern struct { mName: aiString, mDuration: f64, mTicksPerSecond: f64, mNumChannels: c_uint, mChannels: [*c][*c]aiNodeAnim, mNumMeshChannels: c_uint, mMeshChannels: [*c]?*anyopaque, mNumMorphMeshChannels: c_uint, mMorphMeshChannels: [*c]?*anyopaque };

// aiAnimBehaviour enum
pub const aiAnimBehaviour = enum(c_uint) { DEFAULT = 0, CONSTANT = 1, LINEAR = 2, REPEAT = 3 };

pub const aiVector2D = extern struct {
    x: f32,
    y: f32,
};

pub const aiVector3D = extern struct {
    x: f32,
    y: f32,
    z: f32,
};

pub const aiColor3D = extern struct {
    r: f32,
    g: f32,
    b: f32,
};

pub const aiColor4D = extern struct {
    r: f32,
    g: f32,
    b: f32,
    a: f32,
};

pub const aiFace = extern struct {
    mNumIndices: c_uint,
    mIndices: [*c]c_uint,
};

pub const aiMesh = extern struct {
    mPrimitiveTypes: c_uint,
    mNumVertices: c_uint,
    mNumFaces: c_uint,
    mVertices: [*c]aiVector3D,
    mNormals: [*c]aiVector3D,
    mTangents: [*c]aiVector3D,
    mBitangents: [*c]aiVector3D,
    mColors: [8]?*aiColor4D,
    mTextureCoords: [8]?*aiVector3D,
    mNumUVComponents: [8]c_uint,
    mFaces: [*c]aiFace,
    mNumBones: c_uint,
    pad: [4]u8,
    mBones: [*c][*c]aiBone,
    mMaterialIndex: c_uint,
};

pub const aiString = extern struct {
    length: c_uint,
    data: [1024]u8,
};

pub const aiPropertyTypeInfo = enum(c_uint) {
    Float = 0x1,
    Double = 0x2,
    String = 0x3,
    Integer = 0x4,
    Buffer = 0x5,
};

pub const aiMaterialProperty = extern struct {
    mKey: aiString,
    mSemantic: c_uint,
    mIndex: c_uint,
    mDataLength: c_uint,
    mType: aiPropertyTypeInfo,
    mData: [*c]u8,
};

pub const aiTextureType = enum(c_uint) {
    NONE = 0,
    DIFFUSE = 1,
    SPECULAR = 2,
    AMBIENT = 3,
    EMISSIVE = 4,
    HEIGHT = 5,
    NORMALS = 6,
    SHININESS = 7,
    OPACITY = 8,
    DISPLACEMENT = 9,
    LIGHTMAP = 10,
    REFLECTION = 11,
    BASE_COLOR = 12,
    NORMAL_CAMERA = 13,
    EMISSION_COLOR = 14,
    METALNESS = 15,
    DIFFUSE_ROUGHNESS = 16,
    AMBIENT_OCCLUSION = 17,
    UNKNOWN = 18,
    SHEEN = 19,
    CLEARCOAT = 20,
    TRANSMISSION = 21,
    MAYA_BASE = 22,
    MAYA_SPECULAR = 23,
    MAYA_SPECULAR_COLOR = 24,
    MAYA_SPECULAR_ROUGHNESS = 25,
    ANISOTROPY = 26,
    GLTF_METALLIC_ROUGHNESS = 27,
};

pub const aiTextureMapping = enum(c_uint) {
    UV = 0x0,
    SPHERE = 0x1,
    CYLINDER = 0x2,
    BOX = 0x3,
    PLANE = 0x4,
    OTHER = 0x5,
};

pub const aiTextureOp = enum(c_uint) {
    Multiply = 0x0,
    Add = 0x1,
    Subtract = 0x2,
    Divide = 0x3,
    SmoothAdd = 0x4,
    SignedAdd = 0x5,
};

pub const aiTextureMapMode = enum(c_uint) {
    Wrap = 0x0,
    Clamp = 0x1,
    Decal = 0x3,
    Mirror = 0x2,
};

pub const aiMaterial = extern struct {
    mProperties: [*c][*c]aiMaterialProperty,
    mNumProperties: c_uint,
    mNumAllocated: c_uint,
};

pub const aiTexture = extern struct {
    mWidth: c_uint,
    mHeight: c_uint,
    achFormatHint: [4]u8,
    mFilename: aiString,
    pcData: [*c]u8,
};

pub const aiScene = extern struct {
    mFlags: c_uint,
    mRootNode: ?*aiNode,
    mNumMeshes: c_uint,
    mMeshes: [*c][*c]aiMesh,
    mNumMaterials: c_uint,
    mMaterials: [*c][*c]aiMaterial,
    mNumAnimations: c_uint,
    mAnimations: [*c][*c]aiAnimation,
    mNumTextures: c_uint,
    mTextures: [*c][*c]aiTexture,
};

pub const AI_MATKEY_COLOR_DIFFUSE = "$clr.diffuse";
pub const AI_MATKEY_ROUGHNESS_FACTOR = "$mat.roughnessFactor";
pub const AI_MATKEY_METALLIC_FACTOR = "$mat.metallicFactor";

pub extern "c" fn aiGetBranchName() [*c]const u8;
pub extern "c" fn aiGetErrorString() [*c]const u8;
pub extern "c" fn aiGetLegalString() [*c]const u8;
pub extern "c" fn aiGetMaterialFloatArray(
    pMat: ?*const aiMaterial,
    pKey: [*c]const u8,
    type_: c_uint,
    index: c_uint,
    pOut: *f32,
    pMax: *c_uint,
) aiReturn;
pub extern "c" fn aiGetMaterialTexture(
    mat: ?*const aiMaterial,
    type_: aiTextureType,
    index: c_uint,
    path: *aiString,
    mapping: ?*aiTextureMapping,
    uvindex: ?*c_uint,
    blend: ?*f32,
    op: ?*aiTextureOp,
    mapmode: ?*aiTextureMapMode,
    flags: ?*c_uint,
) aiReturn;
pub extern "c" fn aiGetVersionMajor() c_uint;
pub extern "c" fn aiGetVersionMinor() c_uint;
pub extern "c" fn aiGetVersionPatch() c_uint;
pub extern "c" fn aiGetMaterialColor(
    pMat: ?*const aiMaterial,
    pKey: [*c]const u8,
    type_: c_uint,
    index: c_uint,
    pOut: *aiColor4D,
) aiReturn;
pub extern "c" fn aiImportFile(
    pFile: [*c]const u8,
    pFlags: c_uint,
) ?*const aiScene;
pub extern "c" fn aiReleaseImport(scene: ?*const aiScene) void;
pub const aiReturn = enum(c_int) {
    SUCCESS = 0,
    FAILURE = -1,
    OUTOFMEMORY = -3,
};

test "assimp version" {
    try std.testing.expectEqual(6, aiGetVersionMajor());
    try std.testing.expectEqual(0, aiGetVersionMinor());
    try std.testing.expectEqual(6, aiGetVersionPatch());
}

test "load model and process meshes" {
    const model_path = "zig-pkg/N-V-__8AAIXDnA63pHaxPutkZU6w4bBIuJKhlxjxB1TQ9TLW/test/models/glTF/BoxTextured-glTF/BoxTextured.gltf";

    const flags = aiProcess_Triangulate | aiProcess_GenNormals;
    const scene = aiImportFile(model_path, flags) orelse {
        const err = std.mem.sliceTo(aiGetErrorString(), 0);
        std.debug.print("aiImportFile failed: {s}\n", .{err});
        return error.ImportFailed;
    };
    defer aiReleaseImport(scene);
}
