import right as left
import tree

fn main() {
	println(tree.text(tree.wrap(left.Item{ b: 3 })))
	println(tree.text(tree.wrap[left.Item](left.Item{ b: 8 })))
	println(tree.has[left.Item](tree.Any(left.Item{})))
	println(tree.has[int](tree.Any(left.Item{})))
}
