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
	mut y := ?T(none)
	if o != none {
		y = id(o)
	}
	w := y or { return }
	println(w)
}

fn plain(o ?int) {
	mut y := ?int(none)
	if o != none {
		y = id(o)
	}
	w := y or { return }
	println(w)
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
