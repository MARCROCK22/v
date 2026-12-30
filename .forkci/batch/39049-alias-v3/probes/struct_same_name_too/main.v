import units

struct Place {
	n int
}

type Degree = Place

fn main() {
	println(units.same(Degree(Place{1}), Degree(Place{1})))
	println(units.same(Degree(Place{1}), Degree(Place{2})))
	println(units.differ(Degree(Place{1}), Degree(Place{2})))
}
