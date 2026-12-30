import units

type MyDegree = f64

fn main() {
	println(units.mixed(MyDegree(1)))
	println(units.mixed('a'))
}
