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
		y := id(o)
		println(y)
		println(kind(id(o)))
	}
}

fn plain(o ?int) {
	if o != none {
		y := id(o)
		println(y)
		println(kind(id(o)))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
