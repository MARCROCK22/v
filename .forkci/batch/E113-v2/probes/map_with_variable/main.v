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
	mut m := map[string]fn (int) string{}
	$for field in P.fields {
		m[field.name] = h.pair[int]
	}
	println(m['b'](1))
}
