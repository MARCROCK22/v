import units

type Degree = string

fn main() {
	println(units.logic(Degree('a'), Degree('a'), Degree('b')))
	println(units.logic(Degree('a'), Degree('a'), Degree('a')))
}
