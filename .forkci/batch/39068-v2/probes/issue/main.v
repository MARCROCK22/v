struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

struct Hold {
	v Vec[f32]
}

fn listed[T]() []Vec[T] {
	return [vec(1.0, 1.0)]
}

fn returned[T]() Vec[T] {
	return vec(1.0, 1.0)
}

fn main() {
	println(vec(f64(3), f64(3)).x > 0)
	println(listed[f32]()[0].x)
	println(returned[f32]().x)
	h := Hold{
		v: vec(f32(2.0), 2.0)
	}
	println(h.v.x)
}
