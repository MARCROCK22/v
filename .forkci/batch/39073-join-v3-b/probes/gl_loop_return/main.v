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
	f := fn (all []?int) int {
		mut n := 0
		for x in all {
			if x == none {
				return n
			}
			n += x + 1
		}
		return n
	}
	println(f([?int(1), 4, none, 2]))
}
