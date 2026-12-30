struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn main() {
	mut p := ?Point(Point{
		x: 1
	})
	f := fn (mut a ?Point) {
		g := fn [mut a] () {
			println(px(a))
		}
		g()
	}
	f(mut p)
}
