import units

type Text = string

type Degree = Text

fn main() {
	println(units.ops(Degree('a'), Degree('b')))
}
