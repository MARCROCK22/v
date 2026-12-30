import units

type MyDegree = f64

fn main() {
	println(units.twice(MyDegree(1.25), MyDegree(1.25)))
	println(units.twice(MyDegree(1.25), MyDegree(1.75)))
}
