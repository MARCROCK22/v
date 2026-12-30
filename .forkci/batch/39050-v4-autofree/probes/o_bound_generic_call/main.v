fn same[T](x T) T {
	return x
}
fn half[T](x T) int {
	return x.len / 2
}
fn part[T](s T) string {
	return same(s)[..half(s)].to_upper()
}
fn main() {
	println(part('hello'))
}
