struct Point {
mut:
	x i64
	y i64
}

fn show(mut p Point) {
	f := fn [mut p] () {
		old, step := p, 4
		p.x += step
		println(old.x)
	}
	f()
}

fn main() {
	mut p := Point{1, 2}
	show(mut p)
}
