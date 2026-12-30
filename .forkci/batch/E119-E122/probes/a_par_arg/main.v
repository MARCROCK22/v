struct Point {
mut:
	x int
}

fn read(p &Point) {
	println(p.x)
}

fn show(mut o ?Point) {
	if o != none {

		read(&o)
	}
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	show(mut o)
}
