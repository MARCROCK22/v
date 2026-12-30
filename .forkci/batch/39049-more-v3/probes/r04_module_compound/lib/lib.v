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

struct Holder {
mut:
	p Point
}

pub fn run() string {
	mut p := Point{1, 2}
	p += Point{3, 4}
	p -= Point{1, 1}
	mut h := Holder{Point{1, 2}}
	h.p += Point{5, 5}
	mut m := {
		'a': Point{1, 2}
	}
	m['a'] += Point{7, 7}
	return '${p.x} ${h.p.x} ${m['a'].x}'
}
