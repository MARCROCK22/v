import units

type Degree = string

fn main() {
	println(units.find([Degree('a'), Degree('b')], Degree('b')))
}
