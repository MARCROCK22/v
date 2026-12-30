import units

type Degree = string

fn main() {
	println(units.holders(Degree('a'), Degree('a')))
	println(units.holders(Degree('a'), Degree('b')))
}
