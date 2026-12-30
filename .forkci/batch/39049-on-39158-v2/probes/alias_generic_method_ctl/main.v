import units

type MyDegree = f64

fn main() {
	println(units.Pair[MyDegree]{1.25, 1.25}.equal())
	println(units.Pair[MyDegree]{1.25, 1.75}.equal())
}
