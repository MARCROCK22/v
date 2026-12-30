import units

type Degree = f64

fn main() {
	println(units.mixed(Degree(1)))
	println(units.mixed('a'))
}
