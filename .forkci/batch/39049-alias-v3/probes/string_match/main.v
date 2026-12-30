import units

type Degree = string

fn main() {
	println(units.picked(Degree('a'), Degree('b'), true))
	println(units.picked(Degree('a'), Degree('b'), false))
}
