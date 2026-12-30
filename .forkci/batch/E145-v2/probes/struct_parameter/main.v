struct Point {
	x int
}

fn describe[T](name T, a ?Point, b ?&Point, c ?[]string) string {
	p := a or { Point{-1} }
	q := b or { &Point{-2} }
	l := c or { ['none'] }
	return '${name} ${p.x} ${q.x} ${l}'
}

fn main() {
	println(describe('a', none, none, none))
	println(describe('a', Point{1}, none, ['b']))
}
