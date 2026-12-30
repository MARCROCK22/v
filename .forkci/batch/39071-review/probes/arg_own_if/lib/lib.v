module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	if v == .y {
		return 'y'
	}
	return 'no'
}
