fn value_or[T](value ?T, fallback T, limit ?int) T {
	if n := limit {
		println(n)
	}
	return value or { fallback }
}

fn forward[T](fallback T) T {
	return value_or[T](none, fallback, none)
}

struct Box[T] {
	value T
}

fn (b Box[T]) get() T {
	return value_or[T](none, b.value, 1)
}

fn main() {
	println(forward(3))
	println(forward('a'))
	println(Box[f64]{2.5}.get())
	println(Box[string]{'c'}.get())
}
