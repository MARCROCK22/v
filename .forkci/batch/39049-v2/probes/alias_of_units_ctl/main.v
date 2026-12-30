import units

type MyDegree = units.Degree

fn main() {
	println(units.same(MyDegree(1.25), MyDegree(1.75)))
	println(units.same(MyDegree(1.25), MyDegree(2.75)))
}
