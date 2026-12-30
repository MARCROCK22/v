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
	mut p := ?Point(Point{
			x: 1
		})
	mut q := ?[]int([4, 5])
	n := 3
	f := fn [n] (mut a ?Point, mut b ?[]int, c ?int) {
		h := fn [a, b, c, n] () {
			v := b or { []int{} }
			w := c or { 0 }
			println('${px(a)} ${v} ${w} ${n}')
		}
		h()
	}
	f(mut p, mut q, 2)
}
