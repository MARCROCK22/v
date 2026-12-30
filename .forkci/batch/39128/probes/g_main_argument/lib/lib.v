module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T](x T) int {
	_ = x
	return Mode.num()
}
