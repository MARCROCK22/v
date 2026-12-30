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

fn (h Holder[T]) map[U](f fn (T) U) Holder[U] {
	return Holder[U]{f(h.value)}
}

fn top[A](_ A) {
	h := Holder[string]{'q'}
	println(h.map[string, int](fn (s string) int {
			return s.len
		}).value)
	println(h.map[int](fn (s string) int {
			return s.len
		}).value)
}
fn main() {
	top(1.5)
	top('s')
}
