enum Level as u64 {
	a = max_u8
	b = max_u32
	c = max_u64
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
	println(u64(Level.c))
}
