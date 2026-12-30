struct Point {
	mut:
	x int
}

fn (mut p Point) move(by int) {
	p.x += by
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

fn add(mut o ?Point, by int) int {
	if o != none {
		o.x += by
		return o.x
	}
	return -1
}

fn clear(mut o ?Point) {
	o = none
}

fn make(f fn (mut a ?Point) fn () int) fn () int {
	mut p := ?Point(Point{
			x: 6
		})
	return f(mut p)
}

fn main() {
	f := fn (mut a ?Point) fn () int {
		return fn [a] () int {
			return px(a)
		}
	}
	h := make(f)
	mut noise := []int{len: 50, init: index}
	noise << 1
	println(h())
}
