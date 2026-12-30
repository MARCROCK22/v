import units

type MyValue = units.Value

fn main() {
	println(units.same(MyValue('a'), MyValue('b')))
}
