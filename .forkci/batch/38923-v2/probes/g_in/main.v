fn show[T](value T) string {
	return 'show ${value}'
}

struct Box[T] {
	value T
}

fn (a Box[T]) == (b Box[T]) bool {
	return show(a.value) == show(b.value)
}

fn (a Box[T]) < (b Box[T]) bool {
	return show(a.value) < show(b.value)
}

fn main() {
	println(Box[int]{1} in [Box[int]{1}])
}
