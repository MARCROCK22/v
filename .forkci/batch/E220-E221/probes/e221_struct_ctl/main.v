import tree

struct Mine {
	n u32 = 4
}

fn main() {
	println(tree.size[Mine](tree.Slot[Mine]{ v: Mine{} }))
	println(tree.size[tree.Item](tree.Slot[tree.Item]{ v: tree.Item{} }))
}
