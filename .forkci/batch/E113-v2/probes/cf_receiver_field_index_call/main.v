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

struct Host {
	h    Holder[string]
	list []Holder[int]
}

fn make() Holder[bool] {
	return Holder[bool]{true}
}

const fixed = Holder[u8]{9}

fn main() {
	host := Host{
		h:    Holder[string]{'q'}
		list: [Holder[int]{7}]
	}
	$for field in P.fields {
		println(field.name)
		a := host.h.pair[int]
		println(a(1))
		b := host.list[0].pair[int]
		println(b(2))
		c := make().pair[int]
		println(c(3))
		d := fixed.pair[int]
		println(d(4))
	}
}
