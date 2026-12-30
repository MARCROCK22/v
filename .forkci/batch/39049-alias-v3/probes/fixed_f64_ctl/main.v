import units

type MyDegree = [2]f64

fn main() {
	println(units.same(MyDegree([1.0, 2.0]!), MyDegree([1.0, 2.0]!)))
	println(units.same(MyDegree([1.0, 2.0]!), MyDegree([1.0, 3.0]!)))
	println(units.differ(MyDegree([1.0, 2.0]!), MyDegree([1.0, 3.0]!)))
}
