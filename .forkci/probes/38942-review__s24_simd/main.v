import simd

struct V {
	lanes simd.F32x4
}

fn (a V) == (b V) bool {
	return a.lanes[0] == b.lanes[0]
}

fn main() {
	println(V{simd.f32x4(1, 2, 3, 4)} in [V{simd.f32x4(1, 2, 3, 4)}])
	println(V{simd.f32x4(1, 2, 3, 4)} in [V{simd.f32x4(2, 2, 3, 4)}])
}
