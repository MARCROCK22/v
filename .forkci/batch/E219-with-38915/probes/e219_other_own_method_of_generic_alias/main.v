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

fn (b Boxed[T]) size() string {
	return 'size ${T.name}'
}

struct Outer {
	Boxed[string]
}

fn main() {
	println(Outer{}.size())
}
