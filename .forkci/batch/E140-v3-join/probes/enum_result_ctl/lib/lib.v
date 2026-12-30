module lib

pub struct Point {
pub:
	name string
}

pub enum Color {
	north
	south
}

pub fn f[T](a T) string {
	c := a.color()
	return '${c} ${c == a.color()}'
}
