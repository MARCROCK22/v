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
	f := fn [mut o] () {
		if o != none {
			println([o, 7])
			println([7, o])
			println({
				'a': o
			}['a'])
		}
		l := [?int(1), o]
		println(num(l[1]))
		m := {
			'a': o
		}
		println(num(m['a'] or { ?int(0) }))
	}
	f()
}
