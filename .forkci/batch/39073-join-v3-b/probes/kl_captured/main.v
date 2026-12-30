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
	o := ?int(3)
	f := fn [o] () int {
		if o == none {
			return -5
		}
		if v := o {
			return v + (o or { 0 })
		}
		return 0
	}
	println(f())
	if w := o {
		println(w)
	}
	println(o or { 9 })
}
