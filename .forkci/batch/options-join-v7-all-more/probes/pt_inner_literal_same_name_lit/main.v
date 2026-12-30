struct Point {
mut:
	x int
	y int
}

fn (mut p Point) inc() {
	p.x++
}

fn (p Point) sum() int {
	return p.x + p.y
}

struct Holder {
	o ?Point
	p Point
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn times(p Point) int {
	return p.x * 10
}

fn change(mut p Point) {
	p.x = 40
}

fn put(mut o ?Point) {
	o = Point{
		x: 40
	}
}

fn kind[T](v T) string {
	return T.name
}

fn main() {
	run := fn (mut o ?Point) int {
		if o != none {
			g := fn (mut o ?Point) int {
				if o != none {
					return o.y
				}
				return -7
			}
			return g(mut o) + o.x
		}
		return -5
	}
	mut p := ?Point(Point{1, 2})
	mut n := ?Point(none)
	println(run(mut p))
	println(px(p))
	println(run(mut n))
	println(px(n))
}
