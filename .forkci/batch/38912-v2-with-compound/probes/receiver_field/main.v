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

struct Holder {
mut:
	o ?int
	p ?Point
}

fn (mut h Holder) run() {
	f := fn [mut h] () {
		println(num(h.o))
		if h.o != none {
			println(h.o + 1)
		}
		if mut v := h.p {
			println(v.x)
		}
		change(mut h.p)
		println(px(h.p))
		h.o = none
		println(num(h.o))
	}
	f()
}

fn main() {
	mut h := Holder{
		o: 3
		p: Point{
			x: 1
		}
	}
	h.run()
}
