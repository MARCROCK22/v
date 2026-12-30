import tree

struct Item {
	n int = 4
}

fn main() {
	println(tree.first[Item](tree.Slot[Item](Item{})))
	println(tree.first[tree.Item](tree.Slot[tree.Item](tree.Item{})))
	println(tree.is_value[Item](tree.Slot[Item](Item{})))
	println(tree.is_value[Item](tree.Slot[Item](3)))
	println(tree.first[Item](tree.make[Item](Item{})))
}
