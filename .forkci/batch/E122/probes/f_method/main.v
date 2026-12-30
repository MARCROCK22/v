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

fn (h Holder) run2() {
	if h.o != none {
		show(h.o)
	}
}

fn run(h Holder) {
	h.run2()
}

fn main() {
	run(Holder{
			o: 3
		})
}
