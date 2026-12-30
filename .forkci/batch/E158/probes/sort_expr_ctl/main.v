import units

type MyDegree = string

fn main() {
	println(units.ordered([MyDegree('a'), MyDegree('b')]).map(string(it)))
}
