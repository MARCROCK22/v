import m

enum Level as u64 {
	a = m.big
	b = m.max
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
}
