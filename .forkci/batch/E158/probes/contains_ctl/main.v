import units

type MyDegree = string

fn main() {
	println(units.find([MyDegree('a'), MyDegree('b')], MyDegree('b')))
}
