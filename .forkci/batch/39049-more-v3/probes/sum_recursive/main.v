import units

type Value = []Value | string

fn main() {
	println(units.same(Value([Value('a')]), Value([Value('a')])))
	println(units.same(Value([Value('a')]), Value([Value('b')])))
}
