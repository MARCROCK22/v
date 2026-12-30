import m

enum Level as u8 {
	a = m.size
}

fn main() {
	println(u8(Level.a))
}
