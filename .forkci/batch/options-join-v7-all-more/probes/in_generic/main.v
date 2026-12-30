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

fn run[T](mut v ?T) string {
	f := fn [T] (mut o ?T) string {
		if o != none {
			return '${o.x}'
		}
		return 'no'
	}
	return f(mut v)
}

fn main() {
	mut p := ?Point(Point{1, 2})
	println(run[Point](mut p))
}
