fn kind[T](x T) string {
	return T.name
}

fn show[T](x T) string {
	return '${T.name}: ${x}'
}

fn same[T](a T, b T) string {
	return T.name
}

fn count[T](x T, list []T) string {
	return '${T.name} ${list.len}'
}

fn turned[T](list []T, x T) string {
	return '${T.name} ${list.len}'
}

fn run[T](o ?[]T, names [][]string) {
	if o != none {
		println(names.map(|o| show(o[0])))
		println(show(o[0]))
	}
}

fn main() {
	run(?[]int([5]), [['a'], ['b']])
}
