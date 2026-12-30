fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		show(o)
	}
	println(kind(o))
}

fn plain(o ?int) {
	if o != none {
		show(o)
	}
	println(kind(o))
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
