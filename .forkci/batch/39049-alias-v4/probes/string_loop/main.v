import units

type Degree = string

fn main() {
	println(units.grow(Degree('a'), Degree('b'), Degree('abbb')))
}
