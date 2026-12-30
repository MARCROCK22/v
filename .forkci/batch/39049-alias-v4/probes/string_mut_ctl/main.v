import units

type MyDegree = string

fn main() {
	mut d := MyDegree('a')
	println(units.grow(mut d, MyDegree('b')))
	println(d)
}
