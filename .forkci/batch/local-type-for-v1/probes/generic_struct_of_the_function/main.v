fn main() {
	struct Local[T] {
		value T
	}

	$for field in Local[int].fields {
		println(field.name)
	}
	println(Local[int]{}.value)
}
