import units

struct Place {
	n int
}

type MyDegree = Place

fn main() {
	println(units.same(MyDegree(Place{1}), MyDegree(Place{1})))
	println(units.same(MyDegree(Place{1}), MyDegree(Place{2})))
	println(units.differ(MyDegree(Place{1}), MyDegree(Place{2})))
}
