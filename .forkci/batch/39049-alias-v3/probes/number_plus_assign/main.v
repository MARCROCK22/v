import units

type Degree = f64

fn main() {
	println(f64(units.plus(Degree(1), Degree(2))))
	mut d := Degree(1)
	units.plus_mut(mut d, Degree(2))
	println(f64(d))
}
