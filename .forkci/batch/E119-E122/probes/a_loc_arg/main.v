struct Point {
mut:
	x int
}

fn read(p &Point) {
	println(p.x)
}

fn show() {
	mut o := ?Point(Point{
			x: 1
		})
	if o != none {

		read(&o)
	}
}

fn main() {
	show()
}
