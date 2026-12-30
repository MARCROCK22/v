import units

type Degree = string

fn main() {
	println(units.closed(Degree('a'), Degree('a')))
	println(units.closed(Degree('a'), Degree('b')))
}
