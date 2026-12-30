import units

type Degree = string

fn main() {
	println(units.has(Degree('a'), Degree('b'), Degree('b')))
	println(units.has(Degree('a'), Degree('b'), Degree('c')))
}
