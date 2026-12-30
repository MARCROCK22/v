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
		mut x := ?int(o)
		if x == none {
			return -6
		}
		x = maybe(-1)
		n := x or { 9 }
		x = 5
		m := num(x)
		x = none
		return n + m + num(x)
	}
	println(f(3))
	println(f(none))
}
