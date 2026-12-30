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

type Value = Cat | int | string

struct Cat {
	n int
}

fn size(v Value) int {
	return match v {
		Cat { v.n }
		int { v }
		string { v.len }
	}
}

fn main() {
	f := fn (v Value) int {
		if v !is Cat {
			return -5
		}
		mut w := v
		if w !is Cat {
			return -6
		}
		w = Value('abc')
		return size(w)
	}
	println(f(Cat{
				n: 5
			}))
	println(f(Value(3)))
}
