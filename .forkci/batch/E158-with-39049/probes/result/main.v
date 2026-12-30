import units

type Degree = string

fn main() {
	println(units.get(Degree('a'), Degree('b')))
}
