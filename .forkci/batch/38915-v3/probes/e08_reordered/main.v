struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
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

struct First[A, B] {
	Holder[A]
	b B
}

struct Third[A, B, C] {
	Holder[C]
	a A
	b B
}

fn main() {
	o := Outer[int, string]{}
	println(o.names(true))
	println(o.names[bool](true))
	println(o.name())
	f := First[int, string]{}
	println(f.names(true))
	println(f.names[bool](true))
	t := Third[int, f64, string]{}
	println(t.names(1))
	println(t.names[int](1))
}
