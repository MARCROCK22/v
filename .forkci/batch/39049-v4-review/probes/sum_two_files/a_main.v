module main

import units

fn main() {
	a := Value(Thing{'a'})
	b := Value(Thing{'b'})
	println('${units.same(a, a)} ${units.same(a, b)}')
	println('${units.same_pairs(a, a)} ${units.same_pairs(a, b)}')
	println(units.count([a, b, a], a))
	println('${units.same(Value([a, b]), Value([a, b]))} ${units.same(Value([a, b]), Value([b, a]))}')
	println(units.same(units.Value(1), units.Value(2)))
}
