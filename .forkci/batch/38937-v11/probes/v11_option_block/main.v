import m

enum Kind {
	b
	a
}

fn main() {
	println(int(m.Box{}.v))
	println(int(Kind.a))
}
