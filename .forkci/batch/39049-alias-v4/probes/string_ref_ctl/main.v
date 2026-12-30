import units

type MyDegree = string

fn main() {
	x := MyDegree('a')
	y := MyDegree('b')
	println(units.refs(&x, &y))
	println(units.refs(&x, &x))
}
