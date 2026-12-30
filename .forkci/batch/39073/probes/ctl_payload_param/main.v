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

fn move(mut p Point) {
	p.x += 10
}

fn grow(mut a []int) {
	a << 9
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	if o != none {
		move(mut o)
		println(o.x)
	}
	println(px(o))
	mut l := ?[]int([1])
	if l != none {
		grow(mut l)
		println(l.len)
	}
}
