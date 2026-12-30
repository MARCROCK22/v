import units

type MyDegree = string

fn main() {
	println(units.count([MyDegree('a'), MyDegree('b'), MyDegree('a')], MyDegree('a')))
}
