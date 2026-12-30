import m

enum Kind {
	b
	a
}

fn main() {
	mut b := m.Box{}
	println(int(b.v[1].q))
	println(int(Kind.a))
}
