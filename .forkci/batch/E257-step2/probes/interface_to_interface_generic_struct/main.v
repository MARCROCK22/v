interface Sized {
mut:
	size int
}

interface Named {
	name() string
}

struct Box[T] {
mut:
	size  int
	value T
}

fn (b Box[T]) name() string {
	return 'box'
}

fn read(item Named) int {
	if item is Sized {
		return item.size
	}
	return -1
}

fn main() {
	println(read(Box[int]{ size: 2 }))
}
