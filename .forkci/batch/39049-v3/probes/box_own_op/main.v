import units

struct Box[T] {
	key  T
	size int
}

fn (a Box[T]) == (b Box[T]) bool {
	return a.size == b.size
}

fn main() {
	println(units.same(Box[int]{1, 1}, Box[int]{2, 1}))
	println(units.same(Box[int]{1, 1}, Box[int]{1, 2}))
}
