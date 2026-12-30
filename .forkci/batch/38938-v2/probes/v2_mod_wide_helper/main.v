import m

comptime fn below(n u64) u64 {
	return m.max - n
}

enum Level as u64 {
	a = below(1)
	b = below(0) >> 62
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
}
