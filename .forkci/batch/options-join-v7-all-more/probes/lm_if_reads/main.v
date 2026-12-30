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
		if o != none {
			return px(o)
		}
		return -5
	}
	g := fn (mut o ?Point) int {
		if o == none {
			return -5
		}
		if o != none && px(o) == 1 {
			return 1
		}
		return 2
	}
	mut p := ?Point(Point{
			x: 1
		})
	println(f(mut p))
	println(g(mut p))
}
