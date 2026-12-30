struct Holder[T] {
	value T
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

struct P {
	a int
	b string
}

fn main() {
	h := Holder[string]{'q'}
	$for field in P.fields {
		name, f := field.name, h.pair[int]
		println(name + ' ' + f(1))
	}
}
