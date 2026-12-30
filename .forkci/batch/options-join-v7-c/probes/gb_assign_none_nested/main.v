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
	mut x := o
	if x != none {
		if kind(x) == 'int' {
			x = none
		}
	}
	println(kind(x))
}

fn plain(o ?int) {
	mut x := o
	if x != none {
		if kind(x) == 'int' {
			x = none
		}
	}
	println(kind(x))
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
