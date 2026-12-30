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

fn top[A](_ A) {
	h := Holder[string]{'q'}
	println(h.zero[string, int]() + 1)
	println(typeof(h.zero[string, f64]()).name)
	println(h.zero[bool]())
}
fn main() {
	top(1.5)
	top('s')
}
