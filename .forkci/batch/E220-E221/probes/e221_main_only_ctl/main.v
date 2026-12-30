import tree

struct Mine {
	n int = 4
}

fn main() {
	println(tree.first[Mine](tree.Slot[Mine](Mine{})))
}
