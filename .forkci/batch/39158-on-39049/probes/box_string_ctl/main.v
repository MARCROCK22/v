import units

struct MyBox[T] {
	key  T
	size int
}

fn main() {
	println(units.same(MyBox[string]{'a', 1}, MyBox[string]{'a', 1}))
	println(units.same(MyBox[string]{'a', 1}, MyBox[string]{'a', 2}))
}
