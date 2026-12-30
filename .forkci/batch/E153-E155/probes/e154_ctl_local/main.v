struct Point {
mut:
	x i64
	y i64
}

fn main() {
	mut p := Point{1, 2}
	f := fn [mut p] () {
		old := p
		p.x = 5
		println(old.x)
	}
	f()
}
