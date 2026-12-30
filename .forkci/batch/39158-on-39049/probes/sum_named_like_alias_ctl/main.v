import units

type MyDegree = int | string

fn main() {
	println(units.same(MyDegree(1), MyDegree(1)))
	println(units.same(MyDegree(1), MyDegree('a')))
	println(units.same(MyDegree(1), MyDegree(2)))
}
