fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn run[T](o ?T) {
	if o != none {
		show(o)
	}
	other(o)
}

fn other[T](o ?T) {
	if o == none {
		println('none')
		return
	}
	show(o)
}

fn main() {
	run(?int(3))
	run(?string('a'))
	run(?bool(true))
	run(?[]int([1]))
	run(?int(none))
}
