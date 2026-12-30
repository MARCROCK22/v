import units

type Degree = string

fn main() {
	x := Degree('a')
	y := Degree('b')
	println(units.refs(&x, &y))
	println(units.refs(&x, &x))
}
