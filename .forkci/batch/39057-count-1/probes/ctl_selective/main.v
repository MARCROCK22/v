import right { Item, Kind }

type Any = Item | Kind | int

fn show(a Any) string {
	return match a {
		Item { 'item ${a.b}' }
		Kind { 'kind ${a}' }
		int { 'int ${a}' }
	}
}

fn main() {
	println(show(Item{}))
	println(show(right.Item{ b: 3 }))
	println(show(Kind.low))
	println(show(4))
}
