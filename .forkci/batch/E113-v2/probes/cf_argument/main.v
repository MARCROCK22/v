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

fn use(name string, f fn (int) string) string {
	return name + ' ' + f(4)
}

fn plain(f fn (int) string) string {
	return f(5)
}

fn main() {
	h := Holder[string]{'q'}
	$for field in P.fields {
		println(use(field.name, h.pair[int]))
		println(plain(h.pair[int]))
	}
}
