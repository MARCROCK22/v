struct Point {
	mut:
	x int
}

fn change(mut o ?&Point) {
	o = &Point{
		x: 40
	}
}

fn main() {
	mut o := ?&Point(&Point{
			x: 1
		})
	f := fn (mut o ?&Point) {
		if o != none {
			change(mut o)
			println(o.x)
		}
	}
	f(mut o)
	if v := o {
		println(v.x)
	}
}
