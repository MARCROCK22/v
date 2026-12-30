struct Vec[T] {
	x T
}

struct Hold[T] {
	v Vec[T]
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn held[T]() Hold[T] {
	return Hold[T]{
		v: vec(1.5)
	}
}

fn main() {
	println(held[f32]().v.x)
}
