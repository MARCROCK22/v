fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

type Tree = Node | int

struct Node {
	text     string = same('node')
	children []Tree
}

struct Outer {
	tree Tree
}

fn main() {
	o := Outer{}
	if o.tree is Node {
		println('${o.tree.text} ${o.tree.children.len}')
	}
}
