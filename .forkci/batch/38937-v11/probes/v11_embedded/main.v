import m

enum Kind {
	b
	a
}

fn main() {
	println(int(m.Outer{}.v))
	println(int(m.Outer{ n: 1 }.v))
	println(int(Kind.a))
}
