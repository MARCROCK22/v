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

struct Keep {
	name string
	f    fn (int) string = unsafe { nil }
}

fn main() {
	h := Holder[string]{'q'}
	$for field in P.fields {
		k := Keep{
			name: field.name
			f:    h.pair[int]
		}
		println(k.name + ' ' + k.f(1))
	}
}
