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
	mut:
	o ?int
}

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		mut l := []?int{}
		l << o
		l << none
		mut m := map[string]?int{}
		m['a'] = o
		mut h := Holder{
			o: o
		}
		h.o = o
		r := Holder{
			...h
			o: o
		}
		return num(l[0]) + num(m['a']) + num(h.o) + num(r.o)
	}
	println(f(3))
	println(f(none))
}
