fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T) {
	mut x := o
	if x != none {
		show(x)
	}
}

fn plain(o ?int) {
	mut x := o
	if x != none {
		show(x)
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
