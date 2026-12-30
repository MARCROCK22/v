import left
import right

type Both = left.Item | right.Item

fn show(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		right.Item { 'right ${b.b}' }
	}
}

fn grow(mut b Both) {
	match mut b {
		left.Item { b.a += 10 }
		right.Item { b.b += 20 }
	}
}

fn main() {
	mut x := Both(left.Item{})
	mut y := Both(right.Item{})
	grow(mut x)
	grow(mut y)
	println('${show(x)} ${show(y)}')
	if mut y is right.Item {
		y.b = 1
	}
	println(show(y))
}
