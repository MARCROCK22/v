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
	println(typeof(o).name)
	if o != none {
		println(typeof(o).name)
	}
	if o == none {
		return
	}
	println(typeof(o).name)
}

fn plain(o ?int) {
	println(typeof(o).name)
	if o != none {
		println(typeof(o).name)
	}
	if o == none {
		return
	}
	println(typeof(o).name)
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
