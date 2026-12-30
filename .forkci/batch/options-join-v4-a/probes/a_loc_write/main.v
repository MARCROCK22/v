struct Point {
mut:
	x int
}

fn show() {
	mut o := ?Point(Point{
			x: 1
		})
	if o != none {
		mut p := &o
		p.x = 5
		println(p.x)
	}
}

fn main() {
	show()
}
