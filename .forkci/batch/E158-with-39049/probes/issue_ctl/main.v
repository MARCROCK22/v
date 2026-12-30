import units

type MyName = string

fn main() {
	println(units.same(MyName('a'), MyName('a')))
	println(units.add(MyName('a'), MyName('b')))
	println(units.has([MyName('a')], MyName('b')))
}
