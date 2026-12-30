import units

struct Thing {
	name string
}

type Item = Thing | []Item | string

fn inside(a Item, b Item) bool {
	return a == b
}

fn main() {
	a := Item(Thing{'a'})
	b := Item(Thing{'b'})
	println('${units.same(a, a)} ${units.same(a, b)} ${inside(a, a)} ${inside(a, b)}')
}
