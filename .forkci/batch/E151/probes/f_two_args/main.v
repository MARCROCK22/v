fn show[T](x T) {
	println('${T.name}: ${x}')
}

struct Holder {
	o ?int
	all []?int
	s string
}

struct Outer {
	h Holder
}

fn same[T](a T, b T) string {
	_ = a
	_ = b
	return T.name
}

fn run(h Holder) {
	if h.o != none {
		println(same(h.o, 1))
	}
}

fn main() {
	run(Holder{
			o: 3
		})
}
