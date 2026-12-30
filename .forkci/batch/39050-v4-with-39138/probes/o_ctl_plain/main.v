fn same[T](x T) T {
	return x
}
fn plain(x string) string {
	return x
}
fn part[T](s T) string {
	return same(plain(s)[0..2].to_upper())
}
fn main() {
	println(part('hello'))
}
