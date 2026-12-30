type Text = string

type Name = Text

fn same(a Name, b Name) bool {
	return a == b
}

fn main() {
	println(same(Name('a'), Name('a')))
	println(same(Name('a'), Name('b')))
}
