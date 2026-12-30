fn half[T](x T) T {
	return x / 2
}

fn scaled[T](x T) T {
	return x * 100
}

fn five_halves[T]() T {
	return half(5.0)
}

fn percent[T]() T {
	return T(scaled(0.5))
}

fn try_half[T](x T) !T {
	return x / 2
}

fn unwrapped[T]() !T {
	return try_half(5.0)!
}

fn main() {
	println(half(f32(1)))
	println(five_halves[f32]())
	println(five_halves[f64]())
	println(percent[int]())
	println(percent[f32]())
	println(unwrapped[f32]() or { panic(err) })
}
