fn same[T](x T) T {
	return x
}

fn part[T](s T) []int {
	return same(s)[1..].map(it * 2)
}

fn main() {
	println(part([1, 2, 3]!))
}
