fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T) {
	if o != none {
		show(o)
	}
}

fn plain(o ?string) {
	if o != none {
		show(o)
	}
}

fn main() {
	run(?string('a'))
	plain(?string('a'))
}
