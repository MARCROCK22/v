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

struct Outer[A, B] {
	Boxed[B]
	first A
}

fn main() {
	o := Outer[string, int]{}
	println(o.name())
}
