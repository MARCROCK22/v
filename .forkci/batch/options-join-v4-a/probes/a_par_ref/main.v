struct Point {
mut:
	x int
}

fn show(mut o ?&Point) {
	if o != none {
		p := &o
		println((*p).x)
	}
}

fn main() {
	mut o := ?&Point(&Point{
			x: 1
		})
	show(mut o)
}
