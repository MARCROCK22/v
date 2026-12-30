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
	if h.all[0] != none {
		show(h.all[0])
	}
}

fn main() {
	run(Holder{
			all: [?int(3)]
		})
}
