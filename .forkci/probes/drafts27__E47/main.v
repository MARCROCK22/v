import left
import right

type Both = left.Item | right.Item

fn show(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		right.Item { 'right ${b.b}' }
	}
}

fn main() {
	println(show(left.Item{}))
	println(show(right.Item{}))
}
