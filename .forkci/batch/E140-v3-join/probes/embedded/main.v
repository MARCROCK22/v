import lib

struct Base {
	n int
}

fn (b Base) next() int {
	return b.n + 10
}

struct Point {
	Base
}

fn main() {
	println(lib.f(Point{ Base: Base{1} }, 2))
}
