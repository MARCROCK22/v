import m

enum Level {
	a = m.id
	b = m.n
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
