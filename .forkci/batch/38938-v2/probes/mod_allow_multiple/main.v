import m

@[_allow_multiple_values]
enum Level {
	a = m.size
	b = 4
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
