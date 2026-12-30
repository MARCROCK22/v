struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn label[T](x T) string {
	return T.name
}

fn apply[A, B](x A, f fn (A) B) Vec[B] {
	return Vec[B]{f(x), f(x)}
}

fn labels[T]() []string {
	return [label(1.5), label(2), label(T(1))]
}

fn listed[T]() []Vec[T] {
	return [apply(1.5, fn (x f64) T {
		return T(x * 2)
	})]
}

fn main() {
	println(labels[f32]())
	println(listed[f32]()[0].x)
	println(listed[int]()[0].x)
}
