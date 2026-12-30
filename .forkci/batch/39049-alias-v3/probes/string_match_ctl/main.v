import units

type MyDegree = string

fn main() {
	println(units.picked(MyDegree('a'), MyDegree('b'), true))
	println(units.picked(MyDegree('a'), MyDegree('b'), false))
}
