struct Point {
	x int
}
fn (p Point) str() string {
	return 'P${p.x}'
}
fn same[T](x T) T {
	return x
}
fn main() {
	println(same([Point{1}])[..1].str())
}
