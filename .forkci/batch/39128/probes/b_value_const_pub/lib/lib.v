module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

const cb = Mode.num

pub fn f() int {
	return cb()
}
