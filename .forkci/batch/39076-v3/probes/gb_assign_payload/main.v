fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T, v T) {
	mut x := o
	if x != none {
		x = v
		show(x)
	}
}

fn plain(o ?int, v int) {
	mut x := o
	if x != none {
		x = v
		show(x)
	}
}

fn main() {
	run(?int(3), 5)
	plain(?int(3), 5)
}
