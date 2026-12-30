type Id = int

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

struct Outer[T] {
	Holder[T]
	extra T
}

struct Rev[A, B] {
	Holder[B]
	a A
}

fn main() {
	o := Outer[Id]{}
	println(o.name())
	println(o.names('x'))
	println(o.names[string]('x'))
	println(o.names(Id(1)))
	println(o.names[Id](Id(1)))
	r := Rev[string, Id]{}
	println(r.name())
	println(r.names('x'))
	println(r.names[bool](true))
	s := Outer[string]{}
	println(s.names(Id(1)))
	println(s.names[Id](Id(1)))
}
