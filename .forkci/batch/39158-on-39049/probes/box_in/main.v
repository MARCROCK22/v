import units

struct Box[T] {
	key  T
	size int
}

fn main() {
	println(units.has([Box[int]{1, 1}], Box[int]{1, 2}))
	println(units.has([Box[int]{1, 1}], Box[int]{1, 1}))
}
