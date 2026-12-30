import lib

struct Point {
	x int
}

type Label = string

fn (p Point) label() Label {
	return Label('l${p.x}')
}

fn (p Point) labels() []Label {
	return [p.label()]
}

fn (p Point) no_label() ?Label {
	return if p.x > 0 { p.label() } else { none }
}

fn main() {
	println(lib.f(Point{1}))
}
