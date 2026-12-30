module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T]() string {
	a := T.num()
	b := Mode.num()
	return '${a} ${b}'
}
