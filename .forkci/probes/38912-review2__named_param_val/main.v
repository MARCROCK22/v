struct Point {
mut:
	x int
}

fn px(o ?Point) int {
	p := o or { return -1 }
	return p.x
}

fn run(mut a ?Point) {
	h := fn [a] () int {
		return px(a)
	}
	println(h())
}

fn main() {
	mut p := ?Point(Point{
		x: 1
	})
	run(mut p)
}
