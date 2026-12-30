import units

struct Box[T] {
	key  T
	size int
}

fn main() {
	println(units.differ(Box[int]{1, 1}, Box[int]{1, 1}))
	println(units.differ(Box[int]{1, 1}, Box[int]{1, 2}))
}
