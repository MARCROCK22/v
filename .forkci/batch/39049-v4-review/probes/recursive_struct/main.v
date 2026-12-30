import units

struct Node {
	name string
	kids []Node
}

fn main() {
	a := Node{'a', [Node{'b', []}]}
	b := Node{'a', [Node{'c', []}]}
	println('${units.same(a, a)} ${units.same(a, b)}')
	println('${units.has([a], a)} ${units.has([a], b)}')
	println(units.same(units.Node{1, []}, units.Node{2, []}))
}
