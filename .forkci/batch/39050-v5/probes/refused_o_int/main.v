fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	return same(s)[0..2].str()
}
fn main() {
	println(part(5))
}
