import left
import right

type Any = fn (left.Item) int | fn (right.Item) int

fn of_left(i left.Item) int {
	return i.a
}

fn of_right(i right.Item) int {
	return i.b
}

fn show(a Any) string {
	return match a {
		fn (left.Item) int { 'left ${a(left.Item{})}' }
		fn (right.Item) int { 'right ${a(right.Item{})}' }
	}
}

fn main() {
	println(show(of_left))
	println(show(of_right))
}
