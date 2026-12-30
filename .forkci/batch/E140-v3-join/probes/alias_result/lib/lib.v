module lib

pub struct Label {
pub:
	name string
}

pub fn f[T](a T) int {
	c := a.label()
	return int(c) + 1
}
