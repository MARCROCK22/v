import units

type Angle = f64

fn main() {
	println(units.same(Angle(1.25), Angle(1.25)))
	println(units.same(Angle(1.25), Angle(1.75)))
}
