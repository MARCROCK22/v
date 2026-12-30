struct Point {
mut:
	x int
}

fn show(mut o ?Point) {
	if o != none {
		mut p := &o
		p.x = 5
		println(p.x)
	}
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	show(mut o)
	if o != none {
		println(o.x)
	}
}
