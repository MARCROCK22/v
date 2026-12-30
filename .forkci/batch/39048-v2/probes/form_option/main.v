import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	sizes := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	b := boxes.Box{}
	println(b.n or { 0 })
	println(sizes.size)
}
