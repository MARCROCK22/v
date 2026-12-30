import units

type MyDegree = string

fn main() {
	println(units.ops(MyDegree('a'), MyDegree('b')))
	println(units.ops(MyDegree('a'), MyDegree('a')))
}
