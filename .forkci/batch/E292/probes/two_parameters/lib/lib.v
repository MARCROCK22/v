module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[A, B]() int {
	return A.num() * 10 + B.num()
}
