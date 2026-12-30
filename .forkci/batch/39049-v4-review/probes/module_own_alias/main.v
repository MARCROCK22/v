import units

type Degree = f64

fn main() {
	println(units.plain())
	println(units.generic(Degree(1.25), Degree(1.75)))
	println(units.generic(1, 1))
}
