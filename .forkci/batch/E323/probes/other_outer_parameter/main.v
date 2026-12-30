fn wrap[T](x T) T {
	struct Crate {
		value T
	}

	c := Crate{
		value: x
	}
	return c.value
}

fn main() {
	println(wrap(5))
}
