const low = u8(1)

enum Level as u8 {
	a = -low - 5
}

fn main() {
	println(u8(Level.a))
}
