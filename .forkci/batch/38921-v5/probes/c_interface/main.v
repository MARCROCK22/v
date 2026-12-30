struct Point {
	x int
}

fn (p Point) label() string {
	return 'x=${p.x}'
}

interface Named {
	label() string
}

fn same[T](x T) T {
	return x
}

fn label_of(n Named) string {
	return n.label()
}

fn r[T](x T) string {
	p := Point{4}
	return label_of(same(p))
}

fn main() {
	assert same(Named(Point{1})).label() == 'x=1'
	assert same(Point{2}).x == 2
	println(r(1.5))
}
