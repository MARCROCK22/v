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

fn run[A](_ A) {
	h := Holder[string]{'q'}
	$for field in A.fields {
		f := h.pair[int]
		println(field.name + ' ' + f(1))
	}
}

fn main() {
	run(P{1, 'b'})
}
