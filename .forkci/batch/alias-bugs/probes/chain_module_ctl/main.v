import units

type Name = string

fn main() {
	println(units.same(Name('a'), Name('a')))
	println(units.same(Name('a'), Name('b')))
}
