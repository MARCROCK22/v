import units

struct Box[T] {
	key  T
	size int
}

fn main() {
	println(units.same(Box[int]{1, 1}, Box[int]{1, 2}))
	println(units.wrap(Box[int]{1, 1}, Box[int]{1, 1}))
	println(units.wrap(Box[int]{1, 1}, Box[int]{1, 2}))
}
