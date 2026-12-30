fn main() {
	struct Crate[T] {
		value T
	}

	c := Crate{
		value: 5
	}
	println(c.value)
}
