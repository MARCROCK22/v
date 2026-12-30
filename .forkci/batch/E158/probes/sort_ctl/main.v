import units

type MyDegree = string

fn main() {
	println(units.ordered([MyDegree('b'), MyDegree('a')]).map(string(it)))
}
