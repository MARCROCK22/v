import lib

struct MyPoint[T] {
	x T
}

fn (a MyPoint[T]) + (b MyPoint[T]) MyPoint[T] {
	return MyPoint[T]{a.x + b.x}
}

fn (a MyPoint[T]) - (b MyPoint[T]) MyPoint[T] {
	return MyPoint[T]{a.x - b.x}
}

fn main() {
	println(lib.f(MyPoint[int]{1}, MyPoint[int]{2}).x)
}
