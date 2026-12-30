struct Box[T] {
	value T
}

fn get_or[T](box Box[T], value ?T) T {
	return value or { box.value }
}

fn main() {
	println(get_or[int](Box[int]{3}, none))
}
