struct Vec[T] {
	x T
}

fn try_vec[T](x T) !Vec[T] {
	return Vec[T]{x}
}

fn one[T]() !Vec[T] {
	return try_vec(T(1.0))!
}

fn main() {
	wide := try_vec(f64(3)) or { panic(err) }
	println(wide.x)
	v := one[f32]() or { panic(err) }
	println(v.x)
}
