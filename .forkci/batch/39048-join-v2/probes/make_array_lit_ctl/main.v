import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mine := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	b := [boxes.Box{}, boxes.Box{ n: mine.size }]
	println(b.map(it.n))
}
