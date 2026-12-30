struct Box[T] {
	items []T
}

fn (b Box[T]) list() []T {
	return b.items
}

fn main() {
	b := Box[int]{
		items: [1, 2]
	}
	println('${b.list()[1..]}')
}
