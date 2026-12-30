import units

type Degree = string

fn main() {
	println(units.name(Degree('a')).contains('Degree'))
}
