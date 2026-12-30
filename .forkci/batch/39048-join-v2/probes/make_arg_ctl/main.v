import boxes

struct Local {
	size int
	name string
	words []string
}

fn show(b boxes.Box) int {
	return b.n
}

fn main() {
	mine := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	println(show(boxes.Box{}))
	println(mine.size)
}
