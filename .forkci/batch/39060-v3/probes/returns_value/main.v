struct Holder[T] {
	value T
}

fn (h Holder[T]) convert[U]() U {
	return U(h.value)
}

type Boxed[T] = Holder[T]

fn main() {
	b := Boxed[int]{
		value: 3
	}
	x := b.convert[f64]()
	println(x / 2)
}
