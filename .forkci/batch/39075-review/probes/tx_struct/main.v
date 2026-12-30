struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn text(mut a ?Point) string {
	if a != none {
		return if '${a}' == '${Point{3}}' { 'same' } else { '${a}' }
	}
	return 'none'
}

fn main() {
	mut p := ?Point(Point{3})
	println(text(mut p))

	p = none
	println(text(mut p))
}
