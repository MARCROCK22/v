import m

enum Level {
	a = m.sz
	b
}

fn main() {
	println(int(Level.b) - int(Level.a))
}
