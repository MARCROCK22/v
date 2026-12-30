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
	mut p := ?Point(Point{
		x: 1
	})
	f := fn (mut a ?Point) {
		g := fn [mut a] () {
			println(px(a))
			if v := a {
				println(v.x + 1)
			}
		}
		g()
		h := fn [a] () int {
			return px(a)
		}
		println(h())
	}
	f(mut p)
}
