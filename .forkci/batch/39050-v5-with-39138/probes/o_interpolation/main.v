fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	return 'a ${same(s)[0..2].to_upper()} b'
}
fn main() {
	println(part('hello'))
}
