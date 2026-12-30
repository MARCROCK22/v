module lib

pub struct Point {
pub:
	n int
}

fn (p Point) next() Point {
	return Point{p.n + 100}
}

fn (a Point) + (b Point) Point {
	return Point{a.n * b.n}
}

fn make(n int) Point {
	return Point{n}
}

pub fn f[T](a T, b T) string {
	p := make(3) + make(4)
	q := p.next()
	c := a + b
	return '${p.n} ${q.n} ${(q + p).n} ${c.x}'
}
