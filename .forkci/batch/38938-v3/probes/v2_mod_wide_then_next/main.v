import m

enum Level as u64 {
	a = m.max
	b
}

fn main() {
	println(u64(Level.a))
}
