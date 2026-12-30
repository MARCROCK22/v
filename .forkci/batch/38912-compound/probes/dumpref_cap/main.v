struct Point {
mut:
	x int
	y int
}

fn (mut p Point) move() {
	p.x += 10
}

fn num(o ?int) int {
	return o or { -1 }
}

fn str(o ?string) string {
	return o or { 'none' }
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn change(mut o ?Point) {
	o = Point{
		x: 40
	}
}

fn main() {
	mut o := ?&Point(&Point{
		x: 6
	})
	f := fn [mut o] () {
		if o != none {
			println(dump(o).x)
			q := dump(o)
			println(q.x + 1)
		}
	}
	f()
}
