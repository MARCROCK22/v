import units

type MyDegree = string

fn main() {
	println(units.join([MyDegree('a'), MyDegree('b')]))
}
