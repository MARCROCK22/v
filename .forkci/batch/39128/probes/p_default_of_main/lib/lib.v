module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn make[T]() T {
	return T{}
}

pub fn f() int {
	return Mode.num()
}
