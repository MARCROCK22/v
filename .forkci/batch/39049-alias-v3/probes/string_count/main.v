import units

type Degree = string

fn main() {
	println(units.count([Degree('a'), Degree('b'), Degree('a')], Degree('a')))
}
