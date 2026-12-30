module lib

pub enum Mode {
	off
	on = 4
}

pub fn get[T](n int) ?T {
	return T.from(n) or { return none }
}
