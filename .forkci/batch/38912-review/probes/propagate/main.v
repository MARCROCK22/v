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
	mut o := ?int(3)
	f := fn [mut o] () ?int {
		x := o?
		o = none
		y := o?
		return x + y
	}
	println(num(f()))
	g := fn [mut o] () ?int {
		x := o?
		return x + 1
	}
	println(num(g()))
}
