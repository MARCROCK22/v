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

fn run(mut h Holder) {
	if h.o != none {
		show(h.o)
	}
}

fn main() {
	mut h := Holder{
		o: 3
	}
	run(mut h)
}
