import boxes

struct Local {
	size int
	name string
	words []string
}

fn read(b boxes.Box, n int) int {
	return b.n + n
}

fn main() {
	sizes := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	t := spawn read(boxes.Box{}, sizes.size)
	println(t.wait())
}
