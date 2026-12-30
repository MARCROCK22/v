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

fn (h Holder[T]) to[U](u U) Holder[U] {
	return Holder[U]{u}
}

fn top[A](_ A) {
	h := Holder[string]{'q'}
	println(h.to[string, int](4).to[int, bool](true).names[bool, f64](1.5))
	println(h.to[int](4).to[bool](true).names[f64](1.5))
}
fn main() {
	top(1.5)
	top('s')
}
