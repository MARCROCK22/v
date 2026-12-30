import lib

struct Point[T] {
	v T
}

fn (p Point[T]) next() Point[T] {
	return Point[T]{
		v: p.v + p.v
	}
}

fn main() {
	println(lib.f(Point[int]{ v: 3 }).v)
}
