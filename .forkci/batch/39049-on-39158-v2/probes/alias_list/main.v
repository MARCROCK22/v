import units

type Degree = []int

fn main() {
	println(units.same(Degree([1, 2]), Degree([1, 2])))
	println(units.same(Degree([1, 2]), Degree([1, 3])))
}
