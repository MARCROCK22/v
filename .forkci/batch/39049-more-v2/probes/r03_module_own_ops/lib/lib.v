module lib

pub struct Point {
pub:
	x int
	y int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x, a.y}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x, a.y}
}

fn (a Point) < (b Point) bool {
	return a.x < b.x
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

pub fn run() string {
	p, q, r := Point{1, 2}, Point{3, 4}, Point{1, 9}
	mut ps := [q, p]
	ps.sort(a < b)
	add := p + q
	sub := q - p
	less := [p < q, p > q, p <= q, p >= q]
	eq := [p == r, p != r, r in ps, [p] == [r]]
	return '${add.x} ${add.y} ${sub.x} ${less} ${eq} ${ps[0].x}'
}
