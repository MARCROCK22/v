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

fn run[T](o ?T, v T) {
	mut x := o
	if x != none {
		x = v
		show(x)
	}
}

fn plain(o ?int, v int) {
	mut x := o
	if x != none {
		x = v
		show(x)
	}
}

fn main() {
	run(?int(3), 5)
	plain(?int(3), 5)
}
