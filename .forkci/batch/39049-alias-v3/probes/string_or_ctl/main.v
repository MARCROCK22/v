import units

type MyDegree = string

fn main() {
	println(units.got(MyDegree('a'), MyDegree('b'), true))
	println(units.got(MyDegree('a'), MyDegree('b'), false))
}
