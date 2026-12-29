#ifndef EASY_RAYLIB_COMMON_ID_CACHE_H
#define EASY_RAYLIB_COMMON_ID_CACHE_H

extern ID erl_bracket_id;
extern ID erl_bracket_eq_id;
extern ID erl_delete_suffix_bang_id;
extern ID erl_getobj_id;
extern ID erl_setobj_id;
extern ID erl_valid_array_qmark_id;

#define BASE_ID_LIST \
    X(a) \
    X(advanceX) \
    X(animVertices) \
    X(animNormals) \
    X(b) \
    X(baseSize) \
    X(bindPose)  \
    X(boneCount) \
    X(boneIndices) \
    X(boneMatrices) \
    X(boneWeights) \
    X(bones) \
    X(bottom) \
    X(buffer) \
    X(bufferCount) \
    X(bytesize) \
    X(c) \
    X(call) \
    X(capacity) \
    X(channels) \
    X(class) \
    X(codepoints) \
    X(color) \
    X(colors) \
    X(const_get) \
    X(copy) \
    X(count) \
    X(create_from_array) \
    X(ctxType) \
    X(ctxData) \
    X(currentBuffer) \
    X(currentDepth) \
    X(currentPose) \
    X(d) \
    X(data) \
    X(depth) \
    X(direction) \
    X(distance) \
    X(drawCounter) \
    X(draws) \
    X(each) \
    X(elementCount) \
    X(events) \
    X(first) \
    X(format) \
    X(fovy) \
    X(frame) \
    X(frameCount) \
    X(g) \
    X(glyphCount) \
    X(glyphPadding) \
    X(glyphs) \
    X(h) \
    X(height) \
    X(hit) \
    X(id) \
    X(image) \
    X(indices) \
    X(inspect) \
    X(keyframeCount) \
    X(keyframePoses) \
    X(layout) \
    X(left) \
    X(locs) \
    X(looping) \
    X(maps) \
    X(materialCount) \
    X(materials) \
    X(max) \
    X(meshCount) \
    X(meshes) \
    X(meshMaterial) \
    X(min) \
    X(mipmaps) \
    X(mode) \
    X(name) \
    X(normal) \
    X(normals) \
    X(offset) \
    X(offsetX) \
    X(offsetY) \
    X(params) \
    X(parent) \
    X(paths) \
    X(point) \
    X(position) \
    X(processor) \
    X(r) \
    X(recs) \
    X(replace) \
    X(right) \
    X(rotation) \
    X(s) \
    X(sampleRate) \
    X(sampleSize) \
    X(shader) \
    X(size) \
    X(skeleton) \
    X(source) \
    X(stream) \
    X(tangents) \
    X(target) \
    X(texture) \
    X(textureId) \
    X(texcoords) \
    X(texcoords2) \
    X(top) \
    X(to_a) \
    X(to_ary) \
    X(to_enum) \
    X(to_i) \
    X(to_int) \
    X(to_raylib_carray) \
    X(to_rgb) \
    X(to_s) \
    X(transform) \
    X(triangleCount) \
    X(triangles) \
    X(type) \
    X(up) \
    X(v) \
    X(value) \
    X(vaoId) \
    X(vboId) \
    X(vertexAlignment) \
    X(vertexBuffer) \
    X(vertexCount) \
    X(vertices) \
    X(w) \
    X(width) \
    X(x) \
    X(y) \
    X(z) \
    X(zoom)

#if defined(BUILD_PHYSAC)
# define PHYSAC_ID_LIST \
    X(angularVelocity) \
    X(body) \
    X(bodyA) \
    X(bodyB) \
    X(contacts) \
    X(contactCount) \
    X(dynamicFriction) \
    X(enabled) \
    X(freezeOrient) \
    X(force) \
    X(inertia) \
    X(inverseInertia) \
    X(inverseMass) \
    X(isGrounded) \
    X(m00) \
    X(m01) \
    X(m10) \
    X(m11) \
    X(mass) \
    X(radius) \
    X(orient) \
    X(penetration) \
    X(positions) \
    X(restitution) \
    X(shape) \
    X(staticFriction) \
    X(torque) \
    X(useGravity) \
    X(velocity) \
    X(vertexData)

# define COMMON_ID_LIST BASE_ID_LIST PHYSAC_ID_LIST
#else
# define COMMON_ID_LIST BASE_ID_LIST
#endif

#define X(name) extern ID erl_##name##_id;
COMMON_ID_LIST
#undef X

#endif /* EASY_RAYLIB_COMMON_ID_CACHE_H */
