fn main() {
	struct Crate[T] {
		value T
	}

	c := Crate[int]{
		value: 5
	}
	println('${c}'.contains('value: 5'))
}
