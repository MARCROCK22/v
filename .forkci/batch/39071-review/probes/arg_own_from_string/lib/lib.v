module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	x := T.from_string('on') or { v }
	return '${x} ${int(x)}'
}
