struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn literal_first[T](y T) []Vec[T] {
	return [vec(1, y)]
}

fn literal_last[T](x T) []Vec[T] {
	return [vec(x, 1)]
}

fn main() {
	println('${literal_first(f32(2.5))[0].x} ${literal_first(f32(2.5))[0].y}')
	println('${literal_last(f32(2.5))[0].x} ${literal_last(f32(2.5))[0].y}')
	println('${literal_first(u8(200))[0].x} ${literal_first(u8(200))[0].y}')
	println('${literal_first(i64(5_000_000_000))[0].y}')
	println('${literal_first(7)[0].y} ${literal_last(7)[0].x}')
}
