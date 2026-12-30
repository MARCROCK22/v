module lib

pub enum Mode {
	off
	on = 4
}

pub fn show[T](v T) {
	println('${v} ${int(v)}')
}

pub fn num[T](v T) int {
	return int(Mode.on)
}
