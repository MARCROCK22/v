import units

type MyDegree = [2]int

fn main() {
	println(units.same(MyDegree([1, 2]!), MyDegree([1, 2]!)))
	println(units.same(MyDegree([1, 2]!), MyDegree([1, 3]!)))
	println(units.differ(MyDegree([1, 2]!), MyDegree([1, 3]!)))
}
