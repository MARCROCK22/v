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

type MaybeInt = ?int

fn main() {
	f := fn (o MaybeInt) int {
		if o == none {
			return -5
		}
		if v := o {
			return v + (o or { 0 })
		}
		return 0
	}
	println(f(MaybeInt(3)))
	println(f(MaybeInt(none)))
}
