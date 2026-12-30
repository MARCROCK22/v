fn get_or[T](fallback T, value ?T) T {
	return value or { fallback }
}

fn main() {
	println(get_or[string]('x', none))
}
