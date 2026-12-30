struct Point {
mut:
	x int
}

fn show() {
	mut o := ?&Point(&Point{
			x: 1
		})
	if o != none {
		p := &o
		println((*p).x)
	}
}

fn main() {
	show()
}
