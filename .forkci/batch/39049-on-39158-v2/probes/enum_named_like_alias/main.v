import units

enum Degree {
	low
	high
}

fn main() {
	println(units.same(Degree.low, Degree.low))
	println(units.same(Degree.low, Degree.high))
}
