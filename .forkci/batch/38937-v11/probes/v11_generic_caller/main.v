import m

enum Kind {
	b
	a
}

fn show[T](x T) int {
	return int(m.Box{}.v)
}

fn main() {
	println(show(1))
	println(show('x'))
	println(int(Kind.a))
}
