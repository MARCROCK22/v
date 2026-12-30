import left as right
import right as left

type Both = left.Item | right.Item

fn show(b Both) string {
	return match b {
		left.Item { 'b ${b.b}' }
		right.Item { 'a ${b.a}' }
	}
}

fn main() {
	println(show(left.Item{}))
	println(show(right.Item{}))
}
