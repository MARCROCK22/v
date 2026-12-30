fn keyed[T](x T) map[string]T {
	return {
		'k': x
	}
}
fn part[T](s T) string {
	return keyed(s)['k'][0..2].to_upper()
}
fn main() {
	println(part('hello'))
}
