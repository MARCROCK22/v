import m

enum Kind {
	b
	a
}

fn main() {
	println(int(m.Box{ v: m.Kind.a }.v))
	println(int(m.Box{ k: 2 }.v))
	println(int(Kind.a))
}
