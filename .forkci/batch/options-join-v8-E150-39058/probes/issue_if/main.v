struct Point {
mut:
	x int
}

fn main() {
	f := fn (mut o ?Point) {
		if o != none {
			o.x += 2
		}
	}
	mut p := ?Point(Point{
		x: 1
	})
	f(mut p)
	q := p or { return }
	println(q.x)
}
