fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	mut x := o
	for x != none {
		show(x)
		x = none
	}
	println(kind(x))
}

fn plain(o ?int) {
	mut x := o
	for x != none {
		show(x)
		x = none
	}
	println(kind(x))
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
