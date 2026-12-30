const size = 4

@[_allow_multiple_values]
enum Level {
	a = size
	b = 4
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
