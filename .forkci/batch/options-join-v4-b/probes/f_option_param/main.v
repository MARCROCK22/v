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

fn opt[T](a ?T) string {
	_ = a
	return T.name
}

fn run(h Holder) {
	if h.o != none {
		println(opt(h.o))
	}
}

fn main() {
	run(Holder{
			o: 3
		})
}
