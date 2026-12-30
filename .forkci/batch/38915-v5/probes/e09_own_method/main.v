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
}

fn (o Outer[T]) names[U](_ U) string {
	return 'outer ${T.name},${U.name}'
}

struct Plain[T] {
	Holder[T]
}

fn (o Plain[T]) names() string {
	return 'plain ${T.name}'
}

fn main() {
	o := Outer[string]{}
	println(o.names(1))
	println(o.names[int](1))
	println(o.Holder.names(1))
	println(o.Holder.names[int](1))
	p := Plain[string]{}
	println(p.names())
	println(p.Holder.names(1))
}
