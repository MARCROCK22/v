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

type Val = int | string

fn main() {
	mut o := ?Val(Val(8))
	f := fn [mut o] () {
		if o != none {
			if o is int {
				println(o + 1)
			}
			match o {
				int { println(o + 2) }
				string { println(o.len) }
			}
		}
	}
	f()
}
