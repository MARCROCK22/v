import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mine := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	b := boxes.Box{}
	println('${b.a} ${b.n}')
	println(mine.size)
}
