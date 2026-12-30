module lib

pub struct Point {
pub:
	name string
}

fn (p Point) score() u8 {
	return u8(p.name.len)
}

pub fn f[T](a T) bool {
	return a.score() in 250 .. 400
}
