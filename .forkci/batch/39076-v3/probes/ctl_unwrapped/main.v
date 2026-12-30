fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

fn opt[T](x ?T) string {
	_ = x
	return T.name
}

fn run[T](o ?T) {
	x := o or { return }
	show(x)
	if y := o {
		show(y)
	}
	println(kind(o))
	println(opt(o))
}

fn main() {
	run(?int(3))
}
