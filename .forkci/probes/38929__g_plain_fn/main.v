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

struct Obj {}

fn (o Obj) tag[X, Y]() string {
	return '${X.name},${Y.name}'
}

fn plain[X, Y](_ X, _ Y) string {
	return '${X.name},${Y.name}'
}

fn top[A](_ A) {
	obj := Obj{}
	println(plain[int, string](1, 'a'))
	println(plain[string, int]('a', 1))
	println(obj.tag[int, string]())
}
fn main() {
	top(1.5)
	top('s')
}
