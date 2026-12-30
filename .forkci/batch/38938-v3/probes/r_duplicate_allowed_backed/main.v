import m

@[_allow_multiple_values]
enum Level as int {
	a = m.one
	b = m.two
}

fn main() {
	println("${int(Level.a)} ${int(Level.b)}")
}
