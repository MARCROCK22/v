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

struct Outer {
	Holder[string]
}

interface Named {
	name() string
}

fn show(n Named) string {
	return n.name()
}

fn main() {
	println(show(Outer{}))
	n := Named(Outer{})
	println(n.name())
}
