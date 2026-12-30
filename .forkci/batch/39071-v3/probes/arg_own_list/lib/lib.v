module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	l := []T{len: 1}
	return '${l} ${[v]}'
}
