enum Size {
	a = 3
	b = 200
}

const n = u8(200)
const sum = int(Size.b) + int(Size.b)
const mixed = u8(Size.b) + n

fn main() {
	println([sum]u8{}.len)
	println([mixed]u8{}.len)
	println(int(mixed))
}
