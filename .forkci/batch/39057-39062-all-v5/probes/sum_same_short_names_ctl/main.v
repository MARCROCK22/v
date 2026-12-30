import left
import right

type Both = left.Item | right.Thing

fn show(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		right.Thing { 'right ${b.b}' }
	}
}

fn main() {
	println(show(left.Item{}))
	println(show(right.Thing{}))
}
