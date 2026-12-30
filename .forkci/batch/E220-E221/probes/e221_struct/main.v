import tree

struct Item {
	n u32 = 4
}

fn main() {
	println(tree.size[Item](tree.Slot[Item]{ v: Item{} }))
	println(tree.size[tree.Item](tree.Slot[tree.Item]{ v: tree.Item{} }))
}
