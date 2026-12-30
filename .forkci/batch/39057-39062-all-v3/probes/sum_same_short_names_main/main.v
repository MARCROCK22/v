import right

struct Item {
	a int = 1
}

type Both = Item | right.Item

fn show(b Both) string {
	return match b {
		Item { 'own ${b.a}' }
		right.Item { 'right ${b.b}' }
	}
}

fn main() {
	println(show(Item{}))
	println(show(right.Item{}))
}
