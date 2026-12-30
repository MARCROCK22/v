struct Point {
	x int
}
fn (p Point) str() string {
	return 'P${p.x}'
}
fn wrap[T](x T) []T {
	return [x, x]
}
fn part[T](s T) string {
	return wrap(s)[..1].str()
}
fn main() {
	println(part(Point{1}))
}
