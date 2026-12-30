fn value_or[T](value ?T, fallback T) T {
	return value or { fallback }
}

fn main() {
	println(value_or(4, 3))
	println(value_or(none, 3))
	println(value_or(none, 'a'))
	println(value_or(none, 2.5))
}
