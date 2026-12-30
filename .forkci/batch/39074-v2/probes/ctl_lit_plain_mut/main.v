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

fn main() {
	mut p := Point{
		x: 1
	}
	mut l := [1, 2]
	f := fn (mut a Point, mut b []int) {
		h := fn [a, b] () int {
			return a.x + b.len
		}
		println(h())
		a.x = 5
		b << 3
	}
	f(mut p, mut l)
	println(p.x)
	println(l)
}
