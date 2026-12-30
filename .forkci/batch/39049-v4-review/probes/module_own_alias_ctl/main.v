import units

type Angle = f64

fn main() {
	println(units.plain())
	println(units.generic(Angle(1.25), Angle(1.75)))
	println(units.generic(1, 1))
}
