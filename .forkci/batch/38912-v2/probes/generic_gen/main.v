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

fn run[T](x T) {
	mut o := ?T(x)
	f := fn [mut o] [T] () {
		c := o
		if v := o {
			println(v)
		}
		if o != none {
			println(o)
		}
		o = none
		println(o == none)
		if v := c {
			println(v)
		}
	}
	f()
}

fn main() {
	run(3)
}
