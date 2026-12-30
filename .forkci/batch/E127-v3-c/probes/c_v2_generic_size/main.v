const n = 3

fn size[T]() int {
	return int(sizeof(T))
}

fn main() {
	println(size[[n -1]u8]())
}
