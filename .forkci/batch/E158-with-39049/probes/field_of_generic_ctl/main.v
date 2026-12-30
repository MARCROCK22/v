import units

type MyDegree = string

fn main() {
	println(units.holders(MyDegree('a'), MyDegree('a')))
	println(units.holders(MyDegree('a'), MyDegree('b')))
}
