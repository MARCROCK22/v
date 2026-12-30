struct P {
	x int
}
fn (p P) str() string {
	return 'P${p.x}'
}
fn wrap[T](x T) []T {
	return [x, x]
}
fn part[T](s T) string {
	return wrap(s)[..1].str()
}
fn main() {
	println(part(P{1}))
}
