import m

enum Kind {
	b
	a
}

fn main() {
	b := &m.Box{}
	println(int(b.v))
	println(int(Kind.a))
}
