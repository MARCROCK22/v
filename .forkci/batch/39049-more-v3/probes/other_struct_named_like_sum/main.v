import units

struct Value {
	n int
}

fn main() {
	println(units.same(Value{1}, Value{1}))
	println(units.same(Value{1}, Value{2}))
}
