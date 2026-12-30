interface Sized {
mut:
	size int
}

struct Box[T] {
mut:
	size  int
	value T
}

fn grow[T](value T) int {
	mut box := Box[T]{
		value: value
	}
	mut sized := Sized(&box)
	sized.size = 5
	return box.size + 1
}

fn main() {
	println(grow('a'))
}
