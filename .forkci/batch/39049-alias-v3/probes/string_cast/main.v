import units

type Degree = string

fn main() {
	println(units.is_ab(Degree('ab')))
	println(units.is_ab(Degree('a')))
}
