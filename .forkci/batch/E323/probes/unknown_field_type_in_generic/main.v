fn main() {
	struct Crate[T] {
		value T
		other Missing
	}

	c := Crate[int]{
		value: 5
	}
	println(c.value)
}
