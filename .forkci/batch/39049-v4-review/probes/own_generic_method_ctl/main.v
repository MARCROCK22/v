import units

struct Crate[T] {
	key  T
	size int
}

fn main() {
	a := units.Box[int]{1, 1}
	println(a.like(units.Box[int]{1, 2}))
	println(a.twice().key)
	println(units.wrap(3, 3))
	println(units.found('a', 'a'))
	println(Crate[int]{1, 1} == Crate[int]{1, 2})
}
