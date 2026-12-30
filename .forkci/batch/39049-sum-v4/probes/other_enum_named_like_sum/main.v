import units

enum Value {
	a
	b
}

fn main() {
	println(units.same(Value.a, Value.a))
	println(units.same(Value.a, Value.b))
}
