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
	o := h.o
	if o != none {
		show(o)
	}
}

fn main() {
	run(Holder{
			o: 3
		})
}
