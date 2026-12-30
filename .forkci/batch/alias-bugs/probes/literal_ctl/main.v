import units

type MyName = string

fn main() {
	println(units.count(MyName('a'), MyName('b')))
}
