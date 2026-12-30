struct Box[T] {
	value T
}

fn label[T](value ?T, box Box[T]) string {
	v := value or { box.value }
	return '${v}'
}

fn main() {
	println(label(none, Box[int]{3}))
}
