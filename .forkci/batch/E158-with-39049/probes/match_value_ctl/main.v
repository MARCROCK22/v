import units

type MyDegree = string

fn main() {
	println(units.pick(MyDegree('a'), MyDegree('a')))
	println(units.pick(MyDegree('a'), MyDegree('b')))
}
