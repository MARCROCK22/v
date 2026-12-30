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
	step := 5
	mut seen := []int{}
	f := fn [step, mut seen] (mut o ?Point) int {
		if o != none {
			o.x += step
			seen << o.x
		}
		return seen.len
	}
	mut p := ?Point(Point{1, 2})
	println(f(mut p))
	println(f(mut p))
	println(px(p))
}
