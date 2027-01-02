const saved = pair()

fn pair() [2]u8 {
	return [u8(1), 255]!
}

fn main() {
	println(saved)
	println(saved[..].hex())
}
