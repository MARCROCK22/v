struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

fn (mut h Holder[T]) set[U](x T, _ U) string {
	h.value = x
	return U.name
}

struct Shop {
mut:
	box Boxed[string]
}

fn main() {
	mut s := Shop{}
	println(s.box.set[int]('new', 1))
	println(s.box.value)
}
