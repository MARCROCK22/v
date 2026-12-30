fn show[T](x T) T {
	return x
}

fn main() {
	struct Crate[T] {
		value T
	}

	c := show(Crate[int]{
		value: 5
	})
	println(c.value)
	list := [c]
	println(list.len)
}
