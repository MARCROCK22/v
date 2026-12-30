module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.num() int {
	return 4
}

pub fn f[T](x T) string {
	g := Mode.num
	return '${x} ${g()}'
}
