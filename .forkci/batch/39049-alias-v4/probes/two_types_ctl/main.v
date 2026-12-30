import units

type MyDegree = string

fn main() {
	println(units.same(MyDegree('a'), MyDegree('b')))
	println(units.same(units.Degree(1.25), units.Degree(1.75)))
	println(units.same('a', 'a'))
}
