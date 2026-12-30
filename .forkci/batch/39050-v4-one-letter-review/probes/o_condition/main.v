fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	if same(s)[0..1].to_upper() == 'H' {
		return 'yes'
	}
	return 'no'
}
fn main() {
	println(part('hello'))
}
