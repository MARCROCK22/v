import units

struct Box[T] {
	key  T
	size int
}

fn main() {
	println(units.same(Box[string]{'a', 1}, Box[string]{'a', 1}))
	println(units.same(Box[string]{'a', 1}, Box[string]{'a', 2}))
}
