module lib

pub enum Mode {
	off
	on = 4
}

pub fn f() int {
	return Mode.num()
}
