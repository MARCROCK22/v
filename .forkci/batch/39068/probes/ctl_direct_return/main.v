struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn filled[T](x T, n int) []T {
	return []T{len: n, init: x}
}

fn direct[T]() Vec[T] {
	return vec(1.0, 2.5)
}

fn in_parens[T]() Vec[T] {
	return (vec(1.0, 2.5))
}

fn negative[T]() Vec[T] {
	return vec(-1.5, -(2.5))
}

fn computed[T]() Vec[T] {
	return vec(1.0 / 4.0, 3 * (2 + 1))
}

fn whole[T]() Vec[T] {
	return vec(1, 2)
}

fn list[T]() []T {
	return filled(1, 3)
}

fn main() {
	println(vec(f32(1), 2).x)
	println(vec(i64(1), 2).x)
	println(vec(u8(1), 2).x)
	println(filled(f32(1), 1).len + filled(u8(1), 1).len)
	println('${direct[f32]().x} ${direct[f32]().y}')
	println('${in_parens[f32]().x} ${in_parens[f32]().y}')
	println('${negative[f32]().x} ${negative[f32]().y}')
	println('${computed[f32]().x} ${computed[f32]().y}')
	println('${whole[f32]().x} ${whole[i64]().x} ${whole[u8]().y}')
	println(list[f32]())
	println(list[u8]())
}
