fn main() {
	if true {
		struct Crate[T] {
			value T
		}

		c := Crate[int]{
			value: 5
		}
		println(c.value)
	}
}
