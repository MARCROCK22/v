import units

type Degree = string

fn main() {
	println(units.ops(Degree('a'), Degree('b')))
	println(units.own(2, 1))
}
