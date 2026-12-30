import units

type Text = string

type Name = Text

fn main() {
	println(units.same(Name('a'), Name('a')))
	println(units.same(Name('a'), Name('b')))
}
