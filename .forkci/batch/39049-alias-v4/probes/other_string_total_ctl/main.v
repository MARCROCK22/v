import units

type MyDegree = string

fn main() {
	println(units.total([MyDegree('a'), MyDegree('b')]))
}
