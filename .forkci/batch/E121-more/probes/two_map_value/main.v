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

fn run[T](m ?map[string]T, l []?T) {
	if m != none {
		println(count(m['a'], l))
	}
}

fn main() {
	run(?map[string]int({'a': 5}), [?int(1), none])
}
