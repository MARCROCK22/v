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

fn show[T](o Outer[T]) string {
	return o.names(1) + ' ' + o.names[bool](true) + ' ' + o.names(o.extra) + ' ' + o.name()
}

fn whole[T](o T) string {
	return o.names(1) + ' ' + o.names[bool](true)
}

fn rev[A, B](r Rev[A, B], a A) string {
	return r.names(a) + ' ' + r.names[A](a)
}

fn inner[T, U](o Outer[T], u U) string {
	return o.names(u) + ' ' + o.names[U](u)
}

fn main() {
	println(show(Outer[string]{}))
	println(show(Outer[f64]{}))
	println(whole(Outer[string]{}))
	println(whole(Outer[int]{}))
	println(whole(Rev[int, string]{}))
	println(rev(Rev[int, string]{}, 1))
	println(rev(Rev[string, bool]{}, 'a'))
	println(inner(Outer[string]{}, 1))
	println(inner(Outer[int]{}, 'x'))
}
