import left
import right

type Any = left.Item | int

fn has[T](a Any) bool {
	return a is T
}

fn main() {
	println('${has[left.Item](left.Item{})} ${has[int](left.Item{})}')
}
