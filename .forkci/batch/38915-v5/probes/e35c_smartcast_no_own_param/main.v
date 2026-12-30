struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names35[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

struct Outer[A, B] {
	Holder[B]
	a A
}

struct Other {}

type Any = Other | Outer[int, string]

interface Named {
	name() string
}

fn main() {
	a := Any(Outer[int, string]{})
	if a is Outer[int, string] {
		println(a.name())
	}
	n := Named(Outer[int, string]{})
	println(n.name())
}
