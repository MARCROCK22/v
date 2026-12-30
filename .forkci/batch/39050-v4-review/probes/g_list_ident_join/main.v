fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	return s[0..2].join('-')
}

fn main() {
	println(part(['a', 'b', 'c']))
}
