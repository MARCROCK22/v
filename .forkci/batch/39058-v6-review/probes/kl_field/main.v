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

struct Holder {
	o ?int
}

fn main() {
	f := fn (h Holder) int {
		if h.o == none {
			return -5
		}
		a := h.o or { 0 }
		if v := h.o {
			return a + v
		}
		return 0
	}
	println(f(Holder{
				o: 3
			}))
	println(f(Holder{}))
}
