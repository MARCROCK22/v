import left as l
import right { Item }

type Both = Item | l.Item

fn show(b Both) string {
	return match b {
		l.Item { 'left ${b.a}' }
		Item { 'right ${b.b}' }
	}
}

fn main() {
	println(show(l.Item{}))
	println(show(Item{}))
	x := Both(l.Item{})
	println('${x is l.Item} ${x is Item}')
}
