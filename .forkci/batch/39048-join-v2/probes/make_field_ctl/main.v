import boxes

struct Local {
	size int
	name string
	words []string
}

struct Wrap {
	b boxes.Box
}

fn main() {
	mine := Local{ size: 99, name: 'local', words: ['x', 'y', 'z'] }
	w := Wrap{}
	println(w.b.n)
	println(mine.size)
}
