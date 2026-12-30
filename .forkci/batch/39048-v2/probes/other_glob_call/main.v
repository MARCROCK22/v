import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	glob := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	println(boxes.Box{}.n)
	println(glob.size)
}
