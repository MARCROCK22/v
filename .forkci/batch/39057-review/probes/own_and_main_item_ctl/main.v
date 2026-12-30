import tree

struct Mine {
	n int = 4
}

fn main() {
	println(tree.first[Mine](tree.Slot[Mine](Mine{})))
	println(tree.first[tree.Item](tree.Slot[tree.Item](tree.Item{})))
	println(tree.is_value[Mine](tree.Slot[Mine](Mine{})))
	println(tree.is_value[Mine](tree.Slot[Mine](3)))
	println(tree.first[Mine](tree.make[Mine](Mine{})))
}
