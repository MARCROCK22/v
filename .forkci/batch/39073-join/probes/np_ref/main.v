struct Point {
	mut:
	x int
}

fn px(o ?&Point) int {
	p := o or { return -1 }
	return p.x
}

fn change(mut o ?&Point) {
	o = &Point{
		x: 40
	}
}

fn outer(mut o ?&Point) {
	if o != none {
		change(mut o)
		println(px(o))
		println(o.x)
	}
}

fn main() {
	mut o := ?&Point(&Point{
			x: 1
		})
	outer(mut o)
	println(px(o))
}
