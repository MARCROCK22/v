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

fn text(o ?[]int) string {
	v := o or { return 'none' }
	return '${v}'
}

fn main() {
	mut p := ?[]int([1, 2])
	f := fn (mut a ?[]int) {
		h1 := fn [a] () {
			println(text(a))
		}
		h1()
		h2 := fn [mut a] () {
			println(text(a))
		}
		h2()
	}
	f(mut p)
	mut q := ?[]int(none)
	f(mut q)
}
