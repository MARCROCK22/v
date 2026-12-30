type Text = string

type Name = Text

fn same[T](a T, b T) bool {
	return a == b
}

fn main() {
	println(same(Name('a'), Name('a')))
	println(same(Name('a'), Name('b')))
}
