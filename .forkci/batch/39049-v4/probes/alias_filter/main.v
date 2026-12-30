import units

type Degree = f64

fn main() {
	println(units.count([Degree(1.25), Degree(1.75)], Degree(1.75)))
}
