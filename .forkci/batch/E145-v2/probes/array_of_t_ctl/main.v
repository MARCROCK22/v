fn first[T](value ?T, items []T) T {
	return value or { items[0] }
}

fn all[T](items ?[]T, fallback T) []T {
	return items or { [fallback] }
}

fn main() {
	println(first[int](none, [3, 4]))
	println(all[string](none, 'a'))
	println(all[int]([1, 2], 3))
}
