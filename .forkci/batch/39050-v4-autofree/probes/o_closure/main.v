fn same[T](x T) T {
	return x
}
fn part[T](s T) string {
	f := fn [s] () string {
		return same(s)[0..2].to_upper()
	}
	return f()
}
fn main() {
	println(part('hello'))
}
