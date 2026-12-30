import lib

struct Point[T] {
	x T
}

fn (a Point[T]) + (b Point[T]) Point[T] {
	return Point[T]{a.x + b.x}
}

fn (a Point[T]) - (b Point[T]) Point[T] {
	return Point[T]{a.x - b.x}
}

fn main() {
	println(lib.f(Point[int]{1}, Point[int]{2}).x)
}
