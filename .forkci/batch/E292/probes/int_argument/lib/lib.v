module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.add(n int) int {
	return n + 4
}

pub fn f[T]() int {
	return T.add(10)
}
