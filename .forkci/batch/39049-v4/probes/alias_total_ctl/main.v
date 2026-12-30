import units

type MyDegree = f64

fn main() {
	println(f64(units.total([MyDegree(1), MyDegree(2.5)])))
}
