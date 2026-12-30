struct Point {
mut:
	x i64
	y i64
}

fn show(mut p Point) {
	old := p
	p.x = 5
	println(old.x)
}

fn main() {
	mut p := Point{1, 2}
	show(mut p)
}
