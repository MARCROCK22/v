fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T, v T) {
	if o != none {
		show[T](o)
		show(v)
		println(kind([v]))
	}
	println(kind(o))
}

fn main() {
	run(?int(3), 4)
}
