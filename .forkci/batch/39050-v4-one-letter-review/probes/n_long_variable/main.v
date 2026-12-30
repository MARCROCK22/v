struct Point {
	x int
}
fn (p Point) str() string {
	return 'P${p.x}'
}
fn wrap[T](x T) []T {
	return [x, x]
}
fn main() {
	p := Point{1}
	println(wrap(p)[..1].str())
}
