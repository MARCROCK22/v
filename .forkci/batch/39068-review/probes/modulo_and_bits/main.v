struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn text[T](list []Vec[T]) string {
	return list.map('${it.x}/${it.y}').join(' ')
}

fn listed[T]() []Vec[T] {
	return [vec(7 % 4, 2), vec(6 & 3, 1 | 4), vec(5 ^ 1, 2)]
}

fn main() {
	println(text(listed[u8]()))
	println(text(listed[i64]()))
	println(text(listed[u16]()))
}
