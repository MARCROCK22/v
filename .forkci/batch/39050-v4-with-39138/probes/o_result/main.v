fn same[T](x T) T {
	return x
}
fn part[T](s T) !string {
	return same(s)[0..2].to_upper()
}
fn main() {
	println(part('hello') or { 'none' })
}
