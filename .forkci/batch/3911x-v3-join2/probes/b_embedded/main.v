import lib

enum Mode {
	y
	on
}

struct Outer {
	lib.Box
}

fn main() {
	println(Outer{}.n)
}
