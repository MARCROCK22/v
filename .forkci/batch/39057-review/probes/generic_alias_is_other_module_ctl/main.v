import right as r
import tree

fn main() {
	println(tree.text(tree.wrap(r.Item{ b: 3 })))
	println(tree.text(tree.wrap[r.Item](r.Item{ b: 8 })))
	println(tree.has[r.Item](tree.Any(r.Item{})))
	println(tree.has[int](tree.Any(r.Item{})))
}
