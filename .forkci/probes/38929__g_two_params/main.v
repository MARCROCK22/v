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

struct Two[A, B] {
	a A
	b B
}

fn (t Two[A, B]) three[C](_ C) string {
	return '${A.name},${B.name},${C.name}'
}

fn (t Two[X, Y]) other[Z](_ Z) string {
	return '${X.name},${Y.name},${Z.name}'
}

fn (t Two[A, B]) four[C, D](_ C, _ D) string {
	return '${A.name},${B.name},${C.name},${D.name}'
}

fn (t Two[A, B]) mixed[B, C](_ C) string {
	return '${A.name},${B.name},${C.name}'
}

fn top[A](_ A) {
	t := Two[int, string]{1, 'b'}
	println(t.three[int, string, f64](1.5))
	println(t.three[f64](1.5))
	println(t.other[int, string, f64](1.5))
	println(t.other[bool](true))
	println(t.four[int, string, f64, bool](1.5, true))
	println(t.four[f64, bool](1.5, true))
}
fn main() {
	top(1.5)
	top('s')
}
