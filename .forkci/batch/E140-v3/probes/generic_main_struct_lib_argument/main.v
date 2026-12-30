import lib

struct Point[T] {
	x int
	v T
}

fn (a Point[T]) + (b Point[T]) Point[T] {
	return Point[T]{
		x: a.x + b.x
		v: a.v
	}
}

fn (a Point[T]) - (b Point[T]) Point[T] {
	return Point[T]{
		x: a.x - b.x
		v: a.v
	}
}

fn main() {
	a := Point[lib.Item]{
		x: 1
	}
	b := Point[lib.Item]{
		x: 2
	}
	println(lib.f(a, b).x)
}
