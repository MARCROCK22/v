import units

type MyDegree = f64

fn main() {
	println(f64(units.plus(MyDegree(1), MyDegree(2))))
	mut d := MyDegree(1)
	units.plus_mut(mut d, MyDegree(2))
	println(f64(d))
}
