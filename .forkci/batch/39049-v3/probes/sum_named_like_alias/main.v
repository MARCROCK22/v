import units

type Degree = int | string

fn main() {
	println(units.same(Degree(1), Degree(1)))
	println(units.same(Degree(1), Degree('a')))
	println(units.same(Degree(1), Degree(2)))
}
