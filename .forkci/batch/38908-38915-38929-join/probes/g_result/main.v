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

fn (h Holder[T]) try[U](_ U) !string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) may[U](_ U) ?string {
	return '${T.name},${U.name}'
}

fn top[A](_ A) {
	h := Holder[string]{'q'}
	println(h.try[string, int](1) or { "err" })
	println(h.may[string, int](1) or { "none" })
	println(h.try[int](1) or { "err" })
}
fn main() {
	top(1.5)
	top('s')
}
