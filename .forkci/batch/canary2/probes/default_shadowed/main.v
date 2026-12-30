import boxes

struct Local {
	size int
}

fn main() {
	sizes := Local{99}
	println(boxes.Box{}.n)
	println(sizes.size)
}
