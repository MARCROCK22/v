import units

type Degree = f64
type Value = Degree | string

fn main() {
	println(units.same(Value(Degree(1.25)), Value(Degree(1.25))))
	println(units.same(Value(Degree(1.25)), Value(Degree(1.75))))
}
