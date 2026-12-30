module show

pub struct Point {
pub:
	x int
}

pub fn (p Point) str() string {
	return 'show ${p.x}'
}

pub fn own() string {
	p := Point{5}
	return p.str() + ' ${p}'
}

pub fn text[T](x T) string {
	return x.str()
}
