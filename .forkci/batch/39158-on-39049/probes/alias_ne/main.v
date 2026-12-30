import units

type Degree = f64

fn main() {
	println(units.differ(Degree(1.25), Degree(1.25)))
	println(units.differ(Degree(1.25), Degree(1.75)))
}
