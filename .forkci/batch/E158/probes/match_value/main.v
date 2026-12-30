import units

type Degree = string

fn main() {
	println(units.pick(Degree('a'), Degree('a')))
	println(units.pick(Degree('a'), Degree('b')))
}
