import units

struct Pair[T] {
	a T
	b T
}

type Degree = Pair[int]

fn main() {
	println(units.same(Degree(Pair[int]{1, 2}), Degree(Pair[int]{1, 2})))
	println(units.same(Degree(Pair[int]{1, 2}), Degree(Pair[int]{1, 3})))
	println(units.differ(Degree(Pair[int]{1, 2}), Degree(Pair[int]{1, 3})))
}
