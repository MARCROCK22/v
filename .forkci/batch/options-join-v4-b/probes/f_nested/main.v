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

fn run(a Outer) {
	if a.h.o != none {
		show(a.h.o)
	}
}

fn main() {
	run(Outer{
			h: Holder{
				o: 3
			}
		})
}
