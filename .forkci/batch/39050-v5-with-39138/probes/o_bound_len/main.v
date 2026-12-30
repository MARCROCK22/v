fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	return same(s)[0..s.len - 1].to_upper()
}
fn main() {
	println(part('hello'))
}
