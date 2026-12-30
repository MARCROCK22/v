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

fn run[T](o ?[]T) {
	if o != none {
		show(o[0])
		println(first(o))
		println(kind(o))
		for v in o {
			show(v)
		}
	}
}

fn plain(o ?[]int) {
	if o != none {
		show(o[0])
		println(first(o))
		println(kind(o))
		for v in o {
			show(v)
		}
	}
}

fn main() {
	run(?[]int([1, 2]))
	plain(?[]int([1, 2]))
}
