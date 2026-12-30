import c

enum Level as u64 {
	a = c.quarter
	b = c.sum
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
}
