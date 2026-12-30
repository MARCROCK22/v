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

fn run(mut p Point) {
	f := fn [mut p] () {
		p = Point{
			x: 9
		}
	}
	f()
	println(p.x)
}

fn main() {
	mut p := Point{
		x: 1
	}
	run(mut p)
	println(p.x)
}
