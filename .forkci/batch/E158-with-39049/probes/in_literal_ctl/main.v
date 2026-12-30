import units

type MyDegree = string

fn main() {
	println(units.has(MyDegree('a'), MyDegree('b'), MyDegree('b')))
	println(units.has(MyDegree('a'), MyDegree('b'), MyDegree('c')))
}
