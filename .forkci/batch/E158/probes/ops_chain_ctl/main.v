import units

type Text = string

type MyDegree = Text

fn main() {
	println(units.ops(MyDegree('a'), MyDegree('b')))
}
