module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.count(list ...int) int {
	return 4
}

pub fn f[T]() int {
	return T.count(2, 3, 4)
}
