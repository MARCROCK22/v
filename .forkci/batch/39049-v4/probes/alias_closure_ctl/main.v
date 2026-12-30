import units

type MyDegree = f64

fn main() {
	println(units.closed(MyDegree(1.25), MyDegree(1.25)))
	println(units.closed(MyDegree(1.25), MyDegree(1.75)))
}
