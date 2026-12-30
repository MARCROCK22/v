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

fn run(mut o ?Point) {
	f := fn [mut o] () {
		o = Point{
			x: 7
		}
		change(mut o)
		println(px(o))
		o = none
		change(mut o)
		println(px(o))
	}
	f()
}

fn main() {
	mut o := ?Point(Point{
		x: 1
	})
	run(mut o)
}
