fn main() {
	f := fn () int {
		struct Crate[T] {
			value T
		}

		c := Crate[int]{
			value: 5
		}
		return c.value
	}
	println(f())
}
