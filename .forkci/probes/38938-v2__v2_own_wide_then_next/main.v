const max = u64(0xffffffffffffffff)


enum Level as u64 {
	a = max
	b
}

fn main() {
	println(u64(Level.a))
}
