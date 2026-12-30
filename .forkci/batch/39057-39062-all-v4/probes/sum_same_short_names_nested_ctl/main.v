import left
import right

type Both = left.Item | right.Thing

fn show(b Both) string {
	return match b {
		left.Item { 'left' }
		right.Thing { 'right ${b.n}' }
	}
}

fn main() {
	println(show(left.Item('x')))
	println(show(right.Thing{}))
	println(show(right.Thing{ n: 1 }))
}
