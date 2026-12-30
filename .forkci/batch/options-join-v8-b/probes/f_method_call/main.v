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

struct Box {}

fn (b Box) keep[T](x T) {
	_ = x
	println(T.name)
}

fn run(h Holder, b Box) {
	if h.o != none {
		b.keep(h.o)
	}
}

fn main() {
	run(Holder{
			o: 3
		}, Box{})
}
