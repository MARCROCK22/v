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
	mut s := ?string('a'.repeat(3))
	mut l := ?[]string(['x'.repeat(2)])
	f := fn [mut s, mut l] () {
		println(str(s))
		c := s
		if s != none {
			s = 'b'.repeat(4)
			println(s)
		}
		println(str(c))
		if l != none {
			l << 'y'.repeat(2)
			println(l)
		}
		s = none
		println(str(s))
	}
	f()
	println(str(s))
}
