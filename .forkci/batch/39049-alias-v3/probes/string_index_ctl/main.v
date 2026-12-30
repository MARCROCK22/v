import units

type MyDegree = string

fn main() {
	println(units.indexed(MyDegree('a'), MyDegree('b')))
}
