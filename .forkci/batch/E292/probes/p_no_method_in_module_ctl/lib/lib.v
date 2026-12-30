module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T]() int {
	return T.num()
}
