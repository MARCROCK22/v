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

fn swap(mut a ?Point, mut b ?Point) {
	x := px(a)
	y := px(b)
	a = Point{
		x: y
	}
	b = Point{
		x: x
	}
}

fn outer(mut a ?Point, mut b ?Point) {
	if a != none && b != none {
		swap(mut a, mut b)
		println('${a.x} ${b.x}')
	}
}

fn main() {
	mut a := ?Point(Point{
			x: 1
		})
	mut b := ?Point(Point{
			x: 2
		})
	if a != none && b != none {
		swap(mut a, mut b)
		println(a.x)
		println(b.x)
	}
	outer(mut a, mut b)
	println(px(a))
	println(px(b))
}
