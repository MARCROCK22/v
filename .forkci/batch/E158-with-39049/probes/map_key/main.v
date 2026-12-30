import units

type Degree = string

fn main() {
	println(units.keyed(Degree('a'), Degree('b')))
}
