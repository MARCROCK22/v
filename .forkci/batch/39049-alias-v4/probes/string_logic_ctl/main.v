import units

type MyDegree = string

fn main() {
	println(units.logic(MyDegree('a'), MyDegree('a'), MyDegree('b')))
	println(units.logic(MyDegree('a'), MyDegree('a'), MyDegree('a')))
}
