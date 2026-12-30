struct Point {
	x int
}

fn part[T](s T, p Point) string {
	x := p[0..1]
	return '${s} ${x}'
}

fn main() {
	println(part(1, Point{1}))
}
