module lib

pub enum Mode {
	off
	on = 4
	label
	next
}

pub fn f[T](v T) string {
	return '${v.label()} ${v.next(3)}'
}
