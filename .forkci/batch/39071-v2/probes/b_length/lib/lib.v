module lib

pub enum Mode {
	off
	on = 4
}

const size = int(Mode.on)

pub fn f() int {
	a := [size]int{}
	return a.len
}
