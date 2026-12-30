import units

struct Crate[T] {
	key  T
	size int
}

fn main() {
	println(units.same(Crate[int]{1, 1}, Crate[int]{1, 2}))
	println(units.wrap(Crate[int]{1, 1}, Crate[int]{1, 1}))
	println(units.wrap(Crate[int]{1, 1}, Crate[int]{1, 2}))
}
