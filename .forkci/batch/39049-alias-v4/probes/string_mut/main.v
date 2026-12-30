import units

type Degree = string

fn main() {
	mut d := Degree('a')
	println(units.grow(mut d, Degree('b')))
	println(d)
}
