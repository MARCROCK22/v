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

fn collect(h Holder[string], mut out []fn (int) string) {
	$for field in P.fields {
		if field.is_pub {
			continue
		}
		out << h.pair[int]
	}
}

fn main() {
	mut out := []fn (int) string{}
	collect(Holder[string]{'q'}, mut out)
	println(out.len)
	println(out[0](1))
}
