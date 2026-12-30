import units

type MyDegree = f64

fn main() {
	println(units.count([MyDegree(1.25), MyDegree(1.75)], MyDegree(1.75)))
}
