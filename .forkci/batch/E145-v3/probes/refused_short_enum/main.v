fn value_or[T](value ?T, fallback T) T {
	return value or { fallback }
}

fn main() {
	println(value_or(none, .red))
}
