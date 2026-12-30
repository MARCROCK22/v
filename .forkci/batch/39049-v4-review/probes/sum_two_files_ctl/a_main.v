module main

import units

fn main() {
	a := Item(Thing{'a'})
	b := Item(Thing{'b'})
	println('${units.same(a, a)} ${units.same(a, b)}')
	println('${units.same_pairs(a, a)} ${units.same_pairs(a, b)}')
	println(units.count([a, b, a], a))
	println('${units.same(Item([a, b]), Item([a, b]))} ${units.same(Item([a, b]), Item([b, a]))}')
	println(units.same(units.Value(1), units.Value(2)))
}
