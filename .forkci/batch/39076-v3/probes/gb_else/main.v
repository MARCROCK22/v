fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T) {
	if o == none {
		println('none')
	} else {
		show(o)
	}
}

fn plain(o ?int) {
	if o == none {
		println('none')
	} else {
		show(o)
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
