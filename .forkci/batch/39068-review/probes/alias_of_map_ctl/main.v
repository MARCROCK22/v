struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

type Table[T] = map[string]Vec[T]

fn named[T]() Table[T] {
	return {
		'a': vec(T(1.0), T(2.5))
	}
}

fn main() {
	a := named[f32]()
	println(a['a'].y)
	b := named[f64]()
	println(b['a'].y)
}
