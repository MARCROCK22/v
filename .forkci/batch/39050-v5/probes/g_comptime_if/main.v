fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	$if T is string {
		return same(s)[0..2]
	} $else {
		return 'other'
	}
}

fn main() {
	println(part('hello'))
}
