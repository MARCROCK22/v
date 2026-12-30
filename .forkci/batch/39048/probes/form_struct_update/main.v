import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	sizes := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	b := boxes.Box{}
	println('${b.c.name} ${b.c.size}')
	println(sizes.size)
}
