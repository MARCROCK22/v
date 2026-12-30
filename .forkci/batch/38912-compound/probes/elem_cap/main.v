struct Point {
mut:
	x int
	y int
}

fn (mut p Point) move() {
	p.x += 10
}

fn num(o ?int) int {
	return o or { -1 }
}

fn str(o ?string) string {
	return o or { 'none' }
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
	mut o := ?[]int([1, 2])
	f := fn [mut o] () {
		if o != none {
			o[0] = 9
			o[1]++
			o << 4
			println(o)
		}
		println(o or { [] })
	}
	f()
}
