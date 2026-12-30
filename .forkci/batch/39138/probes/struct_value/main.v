fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

struct Point {
	x int
}

fn (p Point) str() string {
	return 'Point(${p.x})'
}

fn show[T](x T) {
	println(wrap(x).str())
	println(same(x).str())
}

fn main() {
	show(Point{1})
}
