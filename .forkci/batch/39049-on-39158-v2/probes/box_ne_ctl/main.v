import units

struct MyBox[T] {
	key  T
	size int
}

fn main() {
	println(units.differ(MyBox[int]{1, 1}, MyBox[int]{1, 1}))
	println(units.differ(MyBox[int]{1, 1}, MyBox[int]{1, 2}))
}
