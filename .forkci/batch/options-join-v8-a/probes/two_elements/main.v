fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn id[T](x T) T {
	return x
}

fn run[T](o ?[]T) {
	if o != none {
		println(same(o[0], o[1]))
		println(count(o[0], o))
	}
}

fn main() {
	run(?[]int([1, 2]))
}
