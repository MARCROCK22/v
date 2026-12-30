import units

type Degree = f64

fn main() {
	println(units.has([Degree(1.25), Degree(2.5)], Degree(2.75)))
	println(units.has([Degree(1.25), Degree(2.5)], Degree(2.5)))
}
