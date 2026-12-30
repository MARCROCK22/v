import units

type Degree = string

fn main() {
	println(units.got(Degree('a'), Degree('b'), true))
	println(units.got(Degree('a'), Degree('b'), false))
}
