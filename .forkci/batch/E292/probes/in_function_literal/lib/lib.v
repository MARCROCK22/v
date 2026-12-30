module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() int {
	call := fn () int {
		return T.num()
	}
	return call()
}
