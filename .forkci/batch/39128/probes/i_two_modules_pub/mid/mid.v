module mid

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 5
}

pub fn f() int {
	return Mode.num()
}
