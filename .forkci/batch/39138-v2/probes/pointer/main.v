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

fn show[T](x &T) {
	println(same(x).str())
	println(wrap(*x).str())
}

fn main() {
	p := &Point{1}
	show(p)
}
