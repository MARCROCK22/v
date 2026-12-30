import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	mine := Local{ size: 99 }
	b := boxes.Box{}
	println('${b.n} ${int(b.k)}')
	println(mine.size)
}
