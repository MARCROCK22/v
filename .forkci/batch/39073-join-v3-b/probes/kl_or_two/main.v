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
	f := fn (o ?int, p ?int) int {
		if o == none {
			return -5
		}
		if p == none {
			return -6
		}
		x := o or { 0 }
		y := p or { 0 }
		if z := p {
			return x + y + z
		}
		return 0
	}
	println(f(3, 2))
	println(f(3, none))
	println(f(none, 2))
}
