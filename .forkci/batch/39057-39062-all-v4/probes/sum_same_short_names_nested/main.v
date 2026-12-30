import left
import right

type Both = left.Item | right.Item

fn show(b Both) string {
	return match b {
		left.Item { 'left' }
		right.Item { 'right ${b.n}' }
	}
}

fn main() {
	println(show(left.Item('x')))
	println(show(right.Item{}))
	println(show(right.Item{ n: 1 }))
}
