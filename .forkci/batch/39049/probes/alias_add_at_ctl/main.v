import units

type MyDegree = f64

fn main() {
	println(f64(units.add_at([MyDegree(1), MyDegree(2.5)], MyDegree(4))))
}
