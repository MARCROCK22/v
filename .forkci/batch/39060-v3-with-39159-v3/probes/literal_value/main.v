struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

fn (h Holder[T]) convert[U]() U {
	return U(h.value)
}

fn main() {
	x := Boxed[int]{
		value: 3
	}.convert[f64]()
	println(x / 2)
}
