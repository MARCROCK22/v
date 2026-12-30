import units

type MyDegree = string

fn main() {
	println(units.options(MyDegree('a'), MyDegree('a')))
	println(units.options(MyDegree('a'), MyDegree('b')))
}
