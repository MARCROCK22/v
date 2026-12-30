import units

type MyDegree = f64

fn main() {
	println(units.has([MyDegree(1.25), MyDegree(2.5)], MyDegree(2.75)))
	println(units.has([MyDegree(1.25), MyDegree(2.5)], MyDegree(2.5)))
}
