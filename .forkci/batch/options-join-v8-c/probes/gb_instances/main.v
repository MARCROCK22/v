fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	return T.name
}

fn id[T](x T) T {
	return x
}

fn same[T](a T, b T) string {
	return T.name
}

fn opt[T](x ?T) string {
	return T.name
}

fn first[T](a []T) string {
	return T.name
}

fn count[T](all ...T) string {
	return '${T.name} ${all.len}'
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
