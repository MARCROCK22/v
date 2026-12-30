import units

type Name = string

fn main() {
	println(units.same(Name('a'), Name('a')))
	println(units.add(Name('a'), Name('b')))
	println(units.has([Name('a')], Name('b')))
}
