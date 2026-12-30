const c = u8(200) + u8(200)

struct Box {
	data [sizeof(u16) + c]u8
}

fn main() {
	box := Box{}
	println(box.data.len == int(sizeof(u16) + c))
	println(sizeof(Box))
	println(c)
}
