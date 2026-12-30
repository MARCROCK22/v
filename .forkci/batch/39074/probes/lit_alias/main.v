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

type Nums = []int

fn main() {
	mut p := ?Nums(Nums([1, 2]))
	f := fn (mut a ?Nums) {
		h := fn [a] () int {
			v := a or { return -1 }
			return v.len
		}
		println(h())
	}
	f(mut p)
}
