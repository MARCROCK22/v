import lib

enum Mode {
	y
	on
}

struct Outer {
	b lib.Box
}

fn main() {
	println(Outer{}.b.n)
}
