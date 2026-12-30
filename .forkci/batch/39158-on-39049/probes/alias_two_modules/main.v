import mid
import units

type Degree = f64

fn main() {
	println(mid.same(Degree(1.25), Degree(1.25)))
	println(mid.same(Degree(1.25), Degree(1.75)))
	println(units.same(units.Degree(1.25), units.Degree(1.75)))
}
