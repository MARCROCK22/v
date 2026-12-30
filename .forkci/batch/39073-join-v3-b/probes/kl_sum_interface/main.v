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

interface Named {
	name() string
}

struct Dog {
	n int
}

fn (d Dog) name() string {
	return 'dog'
}

struct Bird {}

fn (b Bird) name() string {
	return 'b'
}

fn main() {
	f := fn (v Named) int {
		if v !is Dog {
			return -5
		}
		return v.name().len + (v as Dog).n
	}
	println(f(Dog{
				n: 1
			}))
	println(f(Bird{}))
}
