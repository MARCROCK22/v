type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) own[T]() string {
	return T.name
}

fn (h Holder[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) both2[U, T](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) conv[U]() string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) zero[U]() U {
	return U{}
}

fn (h Holder[T]) outer[V](v V) string {
	return h.names[T, V](v) + ' ' + h.names[V](v) + ' ' + h.both[T, V](v) + ' ' + h.both2[V, T](v)
}

fn (h Holder[T]) plain() string {
	return h.names[T, int](1) + ' ' + h.names[int](1)
}

fn main() {
	h := Holder[string]{'q'}
	println(h.outer(1))
	println(h.outer[string, f64](1.5))
	println(h.plain())
	println(Holder[int]{1}.plain())
	println(Holder[int]{1}.outer(true))
}
