import units

struct Thing {
	name string
}

type Value = Thing | []Value | string

fn inside(a Value, b Value) bool {
	return a == b
}

fn main() {
	a := Value(Thing{'a'})
	b := Value(Thing{'b'})
	println('${units.same(a, a)} ${units.same(a, b)} ${inside(a, a)} ${inside(a, b)}')
}
