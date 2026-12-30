import tree

struct Item {
	n int = 4
}

fn main() {
	println(tree.first[Item](tree.Slot[Item](Item{})))
	println(tree.first[tree.Item](tree.Slot[tree.Item](tree.Item{})))
}
