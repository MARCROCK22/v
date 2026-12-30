import units

type MyDegree = string

fn main() {
	println(units.keyed(MyDegree('a'), MyDegree('b')))
}
