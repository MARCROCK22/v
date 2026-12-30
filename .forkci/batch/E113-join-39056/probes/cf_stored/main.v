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
mut:
	f fn (int) string = unsafe { nil }
}

fn main() {
	h := Holder[string]{'q'}
	mut list := []fn (int) string{}
	mut k := Keep{}
	$for field in P.fields {
		list << h.pair[int]
		k.f = h.pair[int]
		println(field.name + ' ' + k.f(1))
		l := Keep{
			f: h.pair[int]
		}
		println(l.f(2))
	}
	println(list.len)
	println(list[1](3))
}
