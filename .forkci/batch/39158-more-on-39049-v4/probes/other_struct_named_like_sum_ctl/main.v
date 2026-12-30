import units

struct MyValue {
	n int
}

fn main() {
	println(units.same(MyValue{1}, MyValue{1}))
	println(units.same(MyValue{1}, MyValue{2}))
}
