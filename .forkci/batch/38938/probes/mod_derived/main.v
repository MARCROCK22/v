import m

enum Level {
	a = m.size
	b = m.other
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
