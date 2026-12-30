interface Shelf[T] {
	get() T
}

struct Numbers {
	n int
}

fn (s Numbers) get() int {
	return s.n
}

fn get_or[T](value ?T, shelf Shelf[T]) T {
	return value or { shelf.get() }
}

fn main() {
	println(get_or[int](none, Numbers{4}))
}
