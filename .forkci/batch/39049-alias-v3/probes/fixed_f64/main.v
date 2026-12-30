import units

type Degree = [2]f64

fn main() {
	println(units.same(Degree([1.0, 2.0]!), Degree([1.0, 2.0]!)))
	println(units.same(Degree([1.0, 2.0]!), Degree([1.0, 3.0]!)))
	println(units.differ(Degree([1.0, 2.0]!), Degree([1.0, 3.0]!)))
}
