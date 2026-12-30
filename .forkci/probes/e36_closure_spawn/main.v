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

fn main() {
	o := Outer[int, string]{}
	f := fn [o] () string {
		return o.names(1) + ' ' + o.names[bool](true)
	}
	println(f())
	t := spawn o.names(1)
	println(t.wait())
	println('${o.names(1)} ${o.names[int](1)}')
	assert o.names(1) == 'string,int'
}
