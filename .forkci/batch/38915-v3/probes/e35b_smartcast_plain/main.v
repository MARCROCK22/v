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

struct Outer {
	Holder[string]
}

struct Other {}

type Any = Other | Outer

fn main() {
	a := Any(Outer{})
	if a is Outer {
		println(a.names35(1))
		println(a.names35[int](1))
	}
}
