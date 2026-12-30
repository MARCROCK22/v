import units

struct Pair[T] {
	a T
	b T
}

type MyDegree = Pair[int]

fn main() {
	println(units.same(MyDegree(Pair[int]{1, 2}), MyDegree(Pair[int]{1, 2})))
	println(units.same(MyDegree(Pair[int]{1, 2}), MyDegree(Pair[int]{1, 3})))
	println(units.differ(MyDegree(Pair[int]{1, 2}), MyDegree(Pair[int]{1, 3})))
}
