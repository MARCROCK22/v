module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() int {
	thread_ := spawn T.num()
	return thread_.wait()
}
