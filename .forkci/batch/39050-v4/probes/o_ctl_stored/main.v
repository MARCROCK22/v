fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	x := same(s)
	return x[0..2].to_upper()
}
fn main() {
	println(part('hello'))
}
