module lib

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

pub fn kinds[T](xs []T) []string {
	return xs.map(kind(it)) + [xs[0]].map(kind(it))
}
