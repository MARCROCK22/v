import units

enum MyValue {
	a
	b
}

fn main() {
	println(units.same(MyValue.a, MyValue.a))
	println(units.same(MyValue.a, MyValue.b))
}
