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

fn run(all []?int) {
	if all[0] != none {
		show(all[0])
	}
}

fn main() {
	run([?int(3)])
}
