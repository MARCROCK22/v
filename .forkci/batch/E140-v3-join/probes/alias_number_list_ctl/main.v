import lib

struct MyPoint {
	x int
}

type Label = string

fn (p MyPoint) label() Label {
	return Label('l${p.x}')
}

fn (p MyPoint) labels() []Label {
	return [p.label()]
}

fn (p MyPoint) no_label() ?Label {
	return if p.x > 0 { p.label() } else { none }
}

fn main() {
	println(lib.f(MyPoint{1}))
}
