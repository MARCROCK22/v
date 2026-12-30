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

fn run(h Holder) {
	if h.s == '' && h.o != none {
		show(h.o)
	}
}

fn main() {
	run(Holder{
			o: 3
		})
}
