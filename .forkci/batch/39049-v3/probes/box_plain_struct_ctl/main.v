import units

struct MyBox {
	key  int
	size int
}

fn main() {
	println(units.same(MyBox{1, 1}, MyBox{1, 1}))
	println(units.same(MyBox{1, 1}, MyBox{1, 2}))
}
