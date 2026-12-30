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

fn run[T](o ?[]T, l []T) {
	if o != none {
		println(count(o[0], l))
		println(turned(l, o[0]))
	}
}

fn main() {
	run(?[]int([5]), [1, 2, 3])
}
