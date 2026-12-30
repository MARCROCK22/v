struct Vec[T] {
	x T
}

fn try_vec[T](x T) !Vec[T] {
	if x < 0 {
		return error('negative')
	}
	return Vec[T]{x}
}

fn opt_vec[T](x T) ?Vec[T] {
	if x < 0 {
		return none
	}
	return Vec[T]{x}
}

fn one[T]() !Vec[T] {
	return try_vec(1.0)!
}

fn two[T]() ?Vec[T] {
	return opt_vec(2.5)?
}

fn three[T]() Vec[T] {
	return try_vec(-1.0) or { return opt_vec(3.5) or { panic('none') } }
}

fn four[T]() !Vec[T] {
	return try_vec(-4.0)!
}

fn five[T]() Vec[T] {
	return opt_vec(-1.0) or { Vec[T]{5.5} }
}

fn main() {
	println((one[f32]() or { panic(err) }).x)
	println((two[f32]() or { panic('none') }).x)
	println(three[f32]().x)
	four[f32]() or { println(err) }
	println(five[f32]().x)
	println((one[f64]() or { panic(err) }).x)
}
