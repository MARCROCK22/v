import units

type Value = units.Value

fn main() {
	println(units.same(Value('a'), Value('b')))
}
