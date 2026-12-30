import units

type MyDegree = f64

fn main() {
	println(units.same(MyDegree(1.25), MyDegree(1.75)))
	println(units.same(units.Degree(1.25), units.Degree(1.75)))
	println(units.has([units.Degree(1.25)], units.Degree(1.75)))
	println(f64(units.total([units.Degree(1), units.Degree(2)])))
	println(units.less(units.Degree(1), units.Degree(2)))
}
