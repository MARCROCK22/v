module lib

pub struct Point {
pub:
	name string
}

fn (a Point) + (b Point) Point {
	return Point{'${a.name}+${b.name}'}
}

fn (p Point) next() Point {
	return Point{p.name + 'n'}
}

fn (p Point) maybe() ?Point {
	return if p.name.len > 0 { p.next() } else { none }
}

fn (p Point) pair() []Point {
	return [p, p.next()]
}

pub fn own() string {
	a := Point{'a'}
	b := a.next()
	c := b.maybe() or { a }
	d := a + c
	if e := d.maybe() {
		l := e.pair()
		return '${d.name} ${e.name} ${l[1].name} ${(a + b).next().name}'
	}
	return ''
}

pub fn f[T](a T, b T) string {
	c := a.next()
	d := b.next()
	return '${c.maybe() != none} ${d.maybe() != none}'
}
