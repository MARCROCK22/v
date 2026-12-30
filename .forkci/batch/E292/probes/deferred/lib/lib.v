module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() int {
	defer {
		println(T.num())
	}
	return 0
}
