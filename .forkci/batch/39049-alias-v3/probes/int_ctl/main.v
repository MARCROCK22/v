import units

type MyDegree = int

fn main() {
	println(units.same(MyDegree(1), MyDegree(1)))
	println(units.same(MyDegree(1), MyDegree(2)))
	println(units.differ(MyDegree(1), MyDegree(2)))
}
