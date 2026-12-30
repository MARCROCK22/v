struct Point {
	mut:
	x int
}

fn (mut p Point) move(by int) {
	p.x += by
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

fn add(mut o ?Point, by int) int {
	if o != none {
		o.x += by
		return o.x
	}
	return -1
}

fn clear(mut o ?Point) {
	o = none
}

fn size(o ?map[string]int) int {
	if v := o {
		return v.len
	}
	return -1
}

fn main() {
	mut p := ?map[string]int({
			'a': 1
		})
	f := fn (mut a ?map[string]int) {
		h1 := fn [a] () {
			println(size(a))
		}
		h1()
		h2 := fn [mut a] () {
			println(size(a))
		}
		h2()
	}
	f(mut p)
	mut q := ?map[string]int(none)
	f(mut q)
}
