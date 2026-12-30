import right

struct Item {
	own int = 7
}

type Both = Item | right.Item

fn show(b Both) string {
	return match b {
		Item { 'own ${b.own}' }
		right.Item { 'right ${b.b}' }
	}
}

fn main() {
	println(show(Item{}))
	println(show(right.Item{}))
}
