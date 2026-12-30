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

struct Keep {
	name string
	f    fn (int) string = unsafe { nil }
}

fn main() {
	h := Holder[string]{'q'}
	$for field in P.fields {
		f := h.pair[int]
		k := Keep{
			name: field.name
			f:    f
		}
		println(k.name + ' ' + k.f(1))
	}
}
