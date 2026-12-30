import units

type Degree = string

fn main() {
	println(units.ordered([Degree('a'), Degree('b')]).map(string(it)))
}
