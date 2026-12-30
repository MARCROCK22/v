const n = u8(200)
const sum = n + n

enum Size {
	a = sum
	b
}

fn main() {
	println(int(Size.a))
	println(int(Size.b))
	println([int(Size.a)]u8{}.len)
}
