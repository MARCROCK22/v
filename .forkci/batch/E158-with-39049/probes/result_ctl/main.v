import units

type MyDegree = string

fn main() {
	println(units.get(MyDegree('a'), MyDegree('b')))
}
