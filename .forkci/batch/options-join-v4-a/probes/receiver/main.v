struct Point {
mut:
	x int
}

fn (mut p Point) move() {
	p.x += 1
}

fn (mut o Point) show_all() {
	p := &o
	println(p.x)
}

fn show(mut o ?Point) {
	if o != none {
		mut p := &o
		p.move()
		println(o.x)
	}
}

fn main() {
	mut o := ?Point(Point{
		x: 1
	})
	show(mut o)
	mut q := Point{
		x: 5
	}
	q.show_all()
}
