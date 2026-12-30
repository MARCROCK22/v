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

fn run[T](o ?[]T, p ?T) {
	if o != none {
		println(same(o[0], p))
	}
}

fn main() {
	run(?[]int([5]), ?int(6))
}
