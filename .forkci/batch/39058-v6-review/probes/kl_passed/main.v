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

struct S {}

fn (s S) get(o ?int) int {
	return o or { -1 }
}

fn all(list ...?int) int {
	return num(list[0])
}

fn gen[T](x ?T) T {
	return x or { T{} }
}

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		return num(o) + S{}.get(o) + all(o, none) + gen(o)
	}
	println(f(3))
	println(f(none))
}
