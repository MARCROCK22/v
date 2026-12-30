import left
import right

type Any = left.Item | int

fn has[T](a Any) bool {
	return a is T
}

fn main() {
	println(has[right.Other](left.Item{}))
}
