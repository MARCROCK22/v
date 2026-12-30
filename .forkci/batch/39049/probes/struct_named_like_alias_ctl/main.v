import units

struct MyDegree {
	x int
	y int
}

fn main() {
	println(units.same(MyDegree{1, 2}, MyDegree{1, 2}))
	println(units.same(MyDegree{1, 2}, MyDegree{1, 3}))
}
