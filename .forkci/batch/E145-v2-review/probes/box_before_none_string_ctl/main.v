struct Box[T] {
	value T
}

fn get_or[T](box Box[T], value ?T) T {
	return value or { box.value }
}

fn main() {
	println(get_or[string](Box[string]{'x'}, none))
}
