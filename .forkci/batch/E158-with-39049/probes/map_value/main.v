import units

type Degree = string

fn main() {
	println(units.maps(Degree('a'), Degree('a')))
	println(units.maps(Degree('a'), Degree('b')))
}
