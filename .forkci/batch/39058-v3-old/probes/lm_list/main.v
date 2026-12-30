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
	f := fn (mut o ?[]int) {
		if o == none {
			return
		}
		o << 3
		o[0] = 9
		for v in o {
			println(v)
		}
	}
	mut a := ?[]int([1])
	f(mut a)
	if v := a {
		println(v)
	}
}
