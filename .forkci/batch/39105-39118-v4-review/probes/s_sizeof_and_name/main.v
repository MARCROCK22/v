const c = i8(127) | u16(8384)

struct Box {
	data [sizeof(u16) * 100 + c]u8
}

fn main() {
	box := Box{}
	println(box.data.len == int(sizeof(u16) * 100 + c))
	println(sizeof(Box))
	println(c)
}
