struct Point {
mut:
	x i64
	y i64
}

fn show(mut p Point) {
	f := fn [p] () {
		old := p
		println(old.x)
		println(sizeof(p))
	}
	f()
}

fn main() {
	mut p := Point{1, 2}
	show(mut p)
}
