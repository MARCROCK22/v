fn half[T](x T) T {
	return x / T(2)
}

fn r[T](x T) f64 {
	n := 3
	return 1.0 + half(n)
}

fn main() {
	// All instances exist, called with typed arguments.
	assert half(f32(5)) == 2.5
	assert half(f64(5)) == 2.5
	n5 := 5
	assert half(n5) == 2
	println(r('q'))
}
