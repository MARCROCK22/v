import left
import right

type Any = left.Item | int

fn show(a Any) string {
	return match a {
		right.Item { 'right' }
		else { 'else' }
	}
}

fn main() {
	println(show(left.Item{}))
}
