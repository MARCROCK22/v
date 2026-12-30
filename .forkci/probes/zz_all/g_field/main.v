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

struct O {
	box Box[int]
}

fn main() {
	println(O{Box[int]{1}} == O{Box[int]{1}})
}
