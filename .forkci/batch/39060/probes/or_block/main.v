struct Holder[T] {
	value T
}

fn (h Holder[T]) try[U](ok bool) ?U {
	if !ok {
		return none
	}
	return U(h.value)
}

type Boxed[T] = Holder[T]

fn main() {
	b := Boxed[int]{
		value: 3
	}
	println(b.try[f64](true) or { 0.5 })
	println(b.try[f64](false) or { 0.5 })
}
