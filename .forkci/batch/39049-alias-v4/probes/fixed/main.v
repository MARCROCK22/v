import units

type Degree = [2]int

fn main() {
	println(units.same(Degree([1, 2]!), Degree([1, 2]!)))
	println(units.same(Degree([1, 2]!), Degree([1, 3]!)))
	println(units.differ(Degree([1, 2]!), Degree([1, 3]!)))
}
