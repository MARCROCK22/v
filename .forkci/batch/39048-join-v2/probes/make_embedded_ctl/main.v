import boxes

struct Local {
	size int
	name string
	words []string
}

struct Wrap {
	boxes.Box
}

fn main() {
	mine := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	w := Wrap{}
	println(w.n)
	println(mine.size)
}
