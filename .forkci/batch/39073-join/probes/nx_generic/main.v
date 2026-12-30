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

fn set[T](mut o ?T, v T) {
	o = v
}

fn main() {
	mut o := ?Point(Point{
			x: 1
		})
	if o != none {
		set(mut o, Point{
				x: 7
			})
		println(o.x)
		set[Point](mut o, Point{
				x: 8
			})
		println(o.x)
	}
	println(px(o))
}
