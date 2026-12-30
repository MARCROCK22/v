import units

type Degree = units.Degree

fn main() {
	println(units.same(Degree(1.25), Degree(1.75)))
	println(units.same(Degree(1.25), Degree(2.75)))
}
