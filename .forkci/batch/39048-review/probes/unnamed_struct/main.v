import boxes

struct Local {
	size  int
	name  string
	words []string
}

fn main() {
	sizes := Local{
		size: 99
		name: 'local'
	}
	println(boxes.Box{}.inner.n)
	println(sizes.size)
}
