import lib

struct Base {
	n int
}

fn (b Base) next() int {
	return b.n + 10
}

struct MyPoint {
	Base
}

fn main() {
	println(lib.f(MyPoint{ Base: Base{1} }, 2))
}
