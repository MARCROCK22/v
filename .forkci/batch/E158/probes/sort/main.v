import units

type Degree = string

fn main() {
	println(units.ordered([Degree('b'), Degree('a')]).map(string(it)))
}
