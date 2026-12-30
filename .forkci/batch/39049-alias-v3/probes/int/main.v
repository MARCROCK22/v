import units

type Degree = int

fn main() {
	println(units.same(Degree(1), Degree(1)))
	println(units.same(Degree(1), Degree(2)))
	println(units.differ(Degree(1), Degree(2)))
}
