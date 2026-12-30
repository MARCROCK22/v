fn same[T](x T) T {
	return x
}
fn part[T](s T) []int {
	return same(s)[1..].filter(it > 2)
}
fn main() {
	println(part([1, 2, 3]!))
}
