import units

type MyDegree = string

fn main() {
	println(units.maps(MyDegree('a'), MyDegree('a')))
	println(units.maps(MyDegree('a'), MyDegree('b')))
}
