import units

type MyDegree = string

fn main() {
	println(units.same(MyDegree('ab'), MyDegree('ab')))
	println(units.differ(MyDegree('ab'), MyDegree('ab')))
	println(units.less(MyDegree('a'), MyDegree('b')))
	println(units.less(MyDegree('b'), MyDegree('b')))
	println(units.add(MyDegree('a'), MyDegree('b')))
}
