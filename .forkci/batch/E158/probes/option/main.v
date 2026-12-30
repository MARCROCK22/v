import units

type Degree = string

fn main() {
	println(units.options(Degree('a'), Degree('a')))
	println(units.options(Degree('a'), Degree('b')))
}
