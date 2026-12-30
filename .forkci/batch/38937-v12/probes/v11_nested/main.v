import m

enum Kind {
	b
	a
}

fn main() {
	println(int(m.Outer{}.box.v))
	println(int(m.Outer{ n: 1 }.box.v))
	println(int(Kind.a))
}
