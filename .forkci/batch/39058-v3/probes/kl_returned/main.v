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
	f := fn (o ?int) ?int {
		if o == none {
			return none
		}
		if num(o) == 1 {
			return o?
		}
		return o
	}
	g := fn (o ?int) (?int, int) {
		if o == none {
			return none, 1
		}
		return o, 2
	}
	println(num(f(3)))
	println(num(f(1)))
	println(num(f(none)))
	a, b := g(4)
	println(num(a) + b)
}
