import units

type Degree = f64

fn main() {
	println(units.twice(Degree(1.25), Degree(1.25)))
	println(units.twice(Degree(1.25), Degree(1.75)))
}
