import units

struct MyBox[T] {
	key  T
	size int
}

fn (a MyBox[T]) == (b MyBox[T]) bool {
	return a.size == b.size
}

fn main() {
	println(units.same(MyBox[int]{1, 1}, MyBox[int]{2, 1}))
	println(units.same(MyBox[int]{1, 1}, MyBox[int]{1, 2}))
}
