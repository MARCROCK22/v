fn same[T](x T) T {
	return x
}

fn part[T](s T) bool {
	return same(s)[1..] == [2, 3]
}

fn main() {
	println(part([1, 2, 3]))
}
