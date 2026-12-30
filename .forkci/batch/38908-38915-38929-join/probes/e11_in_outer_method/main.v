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

fn (o Outer[T]) all() string {
	return o.names(1) + ' ' + o.names[bool](true) + ' ' + o.names(o.extra) + ' ' + o.name()
}

fn (o Outer[T]) with[U](u U) string {
	return o.names(u) + ' ' + o.names[U](u)
}

fn (r &Rev[A, B]) all() string {
	return r.names(r.a) + ' ' + r.names[A](r.a) + ' ' + r.names(1.5)
}

fn main() {
	println(Outer[string]{}.all())
	println(Outer[int]{}.all())
	println(Outer[string]{}.with(1))
	println(Outer[int]{}.with('a'))
	r := Rev[int, string]{}
	println(r.all())
}
