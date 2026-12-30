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

fn (h &Holder[T]) ref[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (mut h Holder[T]) change[U](v T, _ U) string {
	h = Holder[T]{v}
	return '${h.value},${T.name},${U.name}'
}

fn top[A](_ A) {
	h := Holder[string]{'q'}
	p := &Holder[string]{'q'}
	mut m := Holder[string]{'q'}
	println(h.ref[string, int](1))
	println(h.ref[int](1))
	println(p.names[string, int](1))
	println(p.names[int](1))
	println(p.ref[string, int](1))
	println(m.change[string, int]("z", 1))
	println(m.change[int]("y", 1))
	println(m.value)
}
fn main() {
	top(1.5)
	top('s')
}
