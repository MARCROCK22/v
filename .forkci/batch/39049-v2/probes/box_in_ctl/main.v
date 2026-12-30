import units

struct MyBox[T] {
	key  T
	size int
}

fn main() {
	println(units.has([MyBox[int]{1, 1}], MyBox[int]{1, 2}))
	println(units.has([MyBox[int]{1, 1}], MyBox[int]{1, 1}))
}
