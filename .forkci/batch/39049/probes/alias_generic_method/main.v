import units

type Degree = f64

fn main() {
	println(units.Pair[Degree]{1.25, 1.25}.equal())
	println(units.Pair[Degree]{1.25, 1.75}.equal())
}
