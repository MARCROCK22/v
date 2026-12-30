fn same[T](x T) T {
	return x
}

struct Point {
	x int
}

fn (p Point) str() string {
	return 'P${p.x}'
}

fn wrap(x Point) []Point {
	return [x, x]
}

fn main() {
	println(wrap(Point{1})[..1].str())
}
