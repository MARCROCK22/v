fn first[T](items []T, fallback ?T) T {
	return fallback or { items[0] }
}

fn keys[K, V](items map[K]V, key ?K, value ?V) string {
	return '${items.len} ${key == none} ${value == none}'
}

fn apply[T](f fn (T) T, value T, other ?T) T {
	return f(other or { value })
}

fn next(n int) int {
	return n + 1
}

fn main() {
	println(first([3, 4], none))
	println(keys({
		'a': 1
	}, none, none))
	println(apply(next, 5, none))
}
