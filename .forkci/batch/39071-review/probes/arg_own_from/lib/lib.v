module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	x := T.from(1) or { v }
	return x.str()
}
