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

fn run[T](o ?[]?T, l []?T) {
	if o != none && o[0] != none {
		println(kind(o[0]))
		println(count(o[0], l))
	}
}

fn main() {
	run(?[]?int([?int(5), none]), [?int(1), none])
}
