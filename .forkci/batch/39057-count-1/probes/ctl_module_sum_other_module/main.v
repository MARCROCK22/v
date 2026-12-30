import tree
import right

struct Leaf {
	own int
}

fn main() {
	println(tree.text(tree.Leaf{2}))
	println(tree.text([tree.Node(right.Item{}), tree.Leaf{3}]))
	println(tree.text(tree.wrap(tree.Leaf{4})))
	println(Leaf{5}.own)
}
