const count = int(u8(0) - u8(4)) + 8

fn shift(x u32) u32 {
	return x << count
}

fn main() {
	println(count)
	println(shift(1))
}
