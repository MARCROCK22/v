import units

struct MyBox[T] {
	key  T
	size int
}

fn main() {
	println(units.same(MyBox[int]{1, 1}, MyBox[int]{1, 2}))
	println(units.same(units.Box[int]{1, 1}, units.Box[int]{1, 2}))
	println(units.run())
}
