import lib

struct Item {
	k int
}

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
	a := Point[Item]{
		x: 1
	}
	b := Point[Item]{
		x: 2
	}
	println(lib.f(a, b).x)
}
