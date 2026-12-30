fn same[T](x T) T {
	return x
}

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
	list := wrap(Point{1})
	println(list[..1].str())
}
