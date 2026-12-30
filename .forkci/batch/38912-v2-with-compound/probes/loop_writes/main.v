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
	mut all := [?int(3), ?int(none)]
	for mut o in all {
		if o != none {
			o = 5
			o++
		} else {
			o = 1
		}
	}
	println(all.map(num(it)))
	for mut o in all {
		o = none
	}
	println(all.map(num(it)))
	mut m := {
		'a': ?int(3)
	}
	for _, mut o in m {
		if o != none {
			o = 8
		}
	}
	for _, o in m {
		println(num(o))
	}
}
