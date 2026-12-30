import m

enum Kind {
	b
	a
}

fn name() string {
	return 'mine'
}

fn main() {
	println(int(m.Box{}.v))
	println(name())
	println(int(Kind.a))
}
