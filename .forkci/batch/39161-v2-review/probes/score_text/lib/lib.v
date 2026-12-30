module lib

pub struct Point {
pub:
	name string
}

fn (p Point) score() u8 {
	return u8(p.name.len)
}

pub fn f[T](a T) string {
	return '${a.score()}'
}
