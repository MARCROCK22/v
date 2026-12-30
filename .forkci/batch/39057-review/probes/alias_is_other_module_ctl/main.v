import right as r
import tree

type Own = int | r.Item

fn show(o Own) string {
	return match o {
		r.Item { 'own right ${o.b}' }
		int { 'own int ${o}' }
	}
}

fn main() {
	println(tree.text(r.Item{ b: 4 }))
	println(tree.text(tree.Any(r.Item{ b: 5 })))
	println(show(r.Item{ b: 6 }))
	x := tree.Any(r.Item{ b: 7 })
	println('${x is r.Item} ${x is int}')
	if x is r.Item {
		println(x.b)
	}
}
