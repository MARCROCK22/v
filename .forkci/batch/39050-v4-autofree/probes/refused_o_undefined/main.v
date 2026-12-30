fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	return same(other)[0..2].to_upper()
}
fn main() {
	println(part('hello'))
}
