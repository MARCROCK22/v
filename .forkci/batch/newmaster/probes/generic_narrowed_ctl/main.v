fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run(o ?int) {
	mut x := o
	if x != none {
		show(x)
	}
}

fn or_block[T](o ?T) {
	x := o or { return }
	show(x)
}

fn main() {
	run(?int(3))
	or_block(?int(3))
}
