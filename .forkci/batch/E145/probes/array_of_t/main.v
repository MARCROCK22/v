fn first[T](value ?T, items []T) T {
	return value or { items[0] }
}

fn all[T](items ?[]T, fallback T) []T {
	return items or { [fallback] }
}

fn main() {
	println(first(none, [3, 4]))
	println(all(none, 'a'))
	println(all([1, 2], 3))
}
