struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (mut h Holder[T]) set(value T) {
	h.value = value
}

type Boxed[T] = Holder[T]

struct Outer[T] {
	Boxed[T]
}

fn show[T](o Outer[T]) string {
	return o.name()
}

fn main() {
	println(show(Outer[string]{}))
	println(show(Outer[f64]{}))
}
