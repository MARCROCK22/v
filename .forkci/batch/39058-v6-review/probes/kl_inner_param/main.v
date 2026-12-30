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
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		g := fn (p ?int) int {
			if p == none {
				return -7
			}
			if v := p {
				return v + 1
			}
			return 0
		}
		return g(o) + g(none)
	}
	println(f(3))
	println(f(none))
}
