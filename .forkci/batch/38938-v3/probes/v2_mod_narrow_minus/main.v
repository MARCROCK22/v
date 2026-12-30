import m

enum Level as u8 {
	a = -m.low - 5
}

fn main() {
	println(u8(Level.a))
}
