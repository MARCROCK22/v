import right as left
import tree

type Own = int | left.Item

fn show(o Own) string {
	return match o {
		left.Item { 'own right ${o.b}' }
		int { 'own int ${o}' }
	}
}

fn main() {
	println(tree.text(left.Item{ b: 4 }))
	println(tree.text(tree.Any(left.Item{ b: 5 })))
	println(show(left.Item{ b: 6 }))
	x := tree.Any(left.Item{ b: 7 })
	println('${x is left.Item} ${x is int}')
	if x is left.Item {
		println(x.b)
	}
}
