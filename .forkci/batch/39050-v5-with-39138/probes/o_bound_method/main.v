fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	return same(s)[..s.index_u8(`l`)].to_upper()
}
fn main() {
	println(part('hello'))
}
