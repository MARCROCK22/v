import m

enum Level as u32 {
	a = m.max
}

fn main() {
	println(u32(Level.a))
}
