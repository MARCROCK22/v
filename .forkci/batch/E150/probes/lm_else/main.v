fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Point {
	mut:
	x int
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

fn main() {
	f := fn (mut o ?Point) int {
		if o == none {
			o = Point{
				x: 6
			}
		} else {
			o.x++
		}
		return px(o)
	}
	mut p := ?Point(Point{
			x: 1
		})
	mut q := ?Point(none)
	println(f(mut p))
	println(f(mut q))
	println(px(p) + px(q))
}
