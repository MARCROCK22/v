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
		g := fn [mut o] () {
			h := fn [mut o] () {
				if o != none {
					o++
				}
				println(num(o))
			}
			h()
			h()
			println(num(o))
		}
		g()
	}
	f()
}
