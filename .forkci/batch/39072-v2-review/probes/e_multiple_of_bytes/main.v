type Bytes = []u8

fn main() {
	b := Bytes([u8(250), 7])
	println(b.first() + 10)
	println(int(b.first()) + 10)
	println(b.last().hex() + '!')
	println(b.last().ascii_str().len)
	x := u32(b.first()) << 8 | b.last()
	println(x)
}
