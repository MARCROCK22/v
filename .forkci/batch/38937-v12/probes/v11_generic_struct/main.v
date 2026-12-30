import m

enum Kind {
	b
	a
}

fn main() {
	println(int(m.Box[int]{}.v))
	println(int(m.Box[string]{}.v))
	println(int(Kind.a))
}
