struct Vec[T] {
	x T
}

fn (a Vec[T]) + (b Vec[T]) Vec[T] {
	return Vec[T]{a.x + b.x}
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn sum[T]() []Vec[T] {
	return [vec(1.0) + vec(0.5)]
}

fn main() {
	println(sum[f32]()[0].x)
}
