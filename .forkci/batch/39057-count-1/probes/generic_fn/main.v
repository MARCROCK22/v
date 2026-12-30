import left
import right

type Both = left.Item | right.Item

fn same[T](v T) T {
	return v
}

fn wrap[T](v T) Both {
	return Both(v)
}

fn show(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		right.Item { 'right ${b.b}' }
	}
}

fn main() {
	println(show(same(Both(right.Item{}))))
	println(show(wrap(left.Item{3})))
	println(show(wrap(right.Item{ b: 6 })))
}
