const n = u8(200)
const sum = n + n

struct Box {
	data [sum]u8
	pairs [sum][2]u16
}

fn main() {
	box := Box{}
	println(box.data.len)
	println(box.pairs.len)
	println(sizeof(Box))
}
