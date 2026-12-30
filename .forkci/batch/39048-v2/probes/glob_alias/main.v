import boxes

struct Local {
	size int
	name string
	words []string
}

fn main() {
	g := Local{ size: 99 }
	println(boxes.Box{}.n)
	println(g.size)
}
