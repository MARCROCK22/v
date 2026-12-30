import units

struct Item {
	name string
	kids []Item
}

fn main() {
	a := Item{'a', [Item{'b', []}]}
	b := Item{'a', [Item{'c', []}]}
	println('${units.same(a, a)} ${units.same(a, b)}')
	println('${units.has([a], a)} ${units.has([a], b)}')
	println(units.same(units.Node{1, []}, units.Node{2, []}))
}
