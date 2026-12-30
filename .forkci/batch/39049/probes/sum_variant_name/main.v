import units

struct Thing {
	n int
	m int
}

type Value = Thing | string

fn main() {
	println(units.same(Value(Thing{1, 2}), Value(Thing{1, 2})))
	println(units.same(Value(Thing{1, 2}), Value(Thing{1, 3})))
	println(units.same(Value(Thing{1, 2}), Value('a')))
}
