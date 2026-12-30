fn show[T](value T) string {
	return 'v${value}'
}

struct Box[T] {
	value T
}

fn (b Box[T]) str() string {
	return show(b.value)
}

fn main() {
	b := Box[int]{1}
	dump(b)
}
