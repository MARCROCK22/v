struct Box[T] {
mut:
	size  int
	value T
}

fn grow[T](value T) int {
	mut box := Box[T]{
		value: value
	}
	box.size = 5
	return box.size + 1
}

fn main() {
	println(grow('a'))
}
