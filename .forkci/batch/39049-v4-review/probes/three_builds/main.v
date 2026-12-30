import units

type Degree = f64

fn main() {
	println(units.generic(Degree(1.25), Degree(1.75)))
}
