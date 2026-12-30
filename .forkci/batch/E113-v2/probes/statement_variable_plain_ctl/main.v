struct Holder[T] {
	value T
}

fn (h Holder[T]) pair(u int) string {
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
		k := Keep{
			name: field.name
			f:    h.pair
		}
		println(k.name + ' ' + k.f(1))
	}
}
