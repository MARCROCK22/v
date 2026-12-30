import units

type Degree = f64
type MyValue = Degree | string

fn main() {
	println(units.same(MyValue(Degree(1.25)), MyValue(Degree(1.25))))
	println(units.same(MyValue(Degree(1.25)), MyValue(Degree(1.75))))
}
