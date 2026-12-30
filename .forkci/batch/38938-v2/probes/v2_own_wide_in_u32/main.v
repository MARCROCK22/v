const max = u64(0xffffffffffffffff)


enum Level as u32 {
	a = max
}

fn main() {
	println(u32(Level.a))
}
