struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

struct P {
	a int
	b string
}

fn run[A](a A) {
	h := Holder[A]{a}
	$for field in A.fields {
		f := h.names[A]
		println(field.name + ' ' + f(a))
	}
}

fn main() {
	run(P{1, 'b'})
}
