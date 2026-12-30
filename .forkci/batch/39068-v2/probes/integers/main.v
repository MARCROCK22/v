struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn listed[T]() []Vec[T] {
	return [vec(1, 2), vec(3, 100)]
}

fn show[T]() {
	l := listed[T]()
	println('${l[0].x} ${l[0].y} ${l[1].x} ${l[1].y}')
}

fn main() {
	show[i8]()
	show[u8]()
	show[i16]()
	show[u16]()
	show[i32]()
	show[int]()
	show[u32]()
	show[i64]()
	show[u64]()
	show[isize]()
	show[usize]()
	show[f32]()
	show[f64]()
}
