import mid
import units

type MyDegree = f64

fn main() {
	println(mid.same(MyDegree(1.25), MyDegree(1.25)))
	println(mid.same(MyDegree(1.25), MyDegree(1.75)))
	println(units.same(units.Degree(1.25), units.Degree(1.75)))
}
