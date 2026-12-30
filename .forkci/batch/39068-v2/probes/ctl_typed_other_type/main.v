struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

// The typed argument has another type than the result.
fn with_int[T](n int) Vec[T] {
	return vec(1.0, n)
}

fn with_f64[T](n f64) Vec[T] {
	return vec(1.0, n)
}

fn main() {
	println(vec(f32(1), 2).x)
	println('${with_int[f32](3).x} ${with_int[f32](3).y}')
	println('${with_f64[f32](3.5).x} ${with_f64[f32](3.5).y}')
	println('${with_int[f64](3).x} ${with_int[f64](3).y}')
}
