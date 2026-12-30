import units

type MyDegree = string

fn main() {
	println(units.closed(MyDegree('a'), MyDegree('a')))
	println(units.closed(MyDegree('a'), MyDegree('b')))
}
