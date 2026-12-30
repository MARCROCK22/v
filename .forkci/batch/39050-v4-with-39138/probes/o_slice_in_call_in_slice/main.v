fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	return same(same(s)[0..3].to_upper()[0..2])[0..1].to_lower()
}
fn main() {
	println(part('hello'))
}
