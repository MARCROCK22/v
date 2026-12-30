module lib

pub enum Mode {
	off
	on = 4
}

pub fn Mode.show[T](x T) string {
	return '${x} 4'
}

pub fn f() string {
	return Mode.show('x')
}
