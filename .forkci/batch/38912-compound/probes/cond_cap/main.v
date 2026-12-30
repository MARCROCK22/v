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
	mut o := ?int(3)
	f := fn [mut o] () {
		println(o != none && o > 2)
		println(o == none || o > 5)
		if o != none && o + 1 == 4 {
			println('four')
		}
		x := o or { 0 }
		println(x + 1)
	}
	f()
}
