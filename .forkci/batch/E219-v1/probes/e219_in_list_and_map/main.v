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

struct Outer {
	Boxed[string]
}

fn main() {
	list := [Outer{}, Outer{}]
	println(list.map(it.name()))
	m := {'a': Outer{}}
	println(m['a'].name())
}
