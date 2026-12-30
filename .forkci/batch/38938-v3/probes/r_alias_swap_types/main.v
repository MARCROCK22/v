import m

enum Level as u64 {
	a = m.half
	b = m.small
}

fn main() {
	println("${u64(Level.a)} ${u64(Level.a) == m.half}")
	println("${u64(Level.b)} ${u64(Level.b) == u64(m.small)}")
}
