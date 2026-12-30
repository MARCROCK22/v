fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn copied[T](o ?T) {
	mut x := o
	if x != none {
		show(x)
	}
}

fn main() {
	copied(?int(3))
	copied(?string('a'))
}
