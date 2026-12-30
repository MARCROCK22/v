struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn clear(mut o ?Point) {
	o = none
}

fn main() {
	mut o := ?Point(Point{3})
	if o == none {
		return
	}
	clear(mut o)
	println(if o == none { 'none' } else { 'value' })
}
