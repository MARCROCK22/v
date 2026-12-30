import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	sizes := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	b := []boxes.Box{ len: 2 }
	println(b[1].n)
	println(sizes.size)
}
