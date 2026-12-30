struct Pair {
	a i64
	b i64
}

const c = i8(100) | u16(sizeof(Pair) * 100)

struct Box {
	data [c]u8
}

fn main() {
	box := Box{}
	println(box.data.len == int(c))
	println(sizeof(Box))
	println(c)
}
