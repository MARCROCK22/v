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

type IntHolder = Holder[int]

struct Outer[T] {
	IntHolder
	extra T
}

struct Plain {
	IntHolder
}

fn main() {
	o := Outer[string]{}
	println(o.names(true))
	println(o.names[bool](true))
	println(o.name())
	p := Plain{}
	println(p.names(true))
	println(p.names[bool](true))
	println(p.name())
}
