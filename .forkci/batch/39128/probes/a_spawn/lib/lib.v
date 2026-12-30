module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f() int {
	t := spawn Mode.num()
	return t.wait()
}
