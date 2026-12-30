struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

type Row[T] = []Vec[T]

fn listed[T]() Row[T] {
	return [vec(T(1.0), T(2.5))]
}

fn main() {
	a := listed[f32]()
	println(a[0].y)
	b := listed[f64]()
	println(b[0].y)
}
