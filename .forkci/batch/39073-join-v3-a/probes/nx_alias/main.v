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

fn set(mut o ?Nums) {
	o = Nums([7, 8])
}

fn main() {
	mut o := ?Nums(Nums([1]))
	if o != none {
		set(mut o)
		println(o.len)
	}
	if v := o {
		println(v.len)
	}
}
