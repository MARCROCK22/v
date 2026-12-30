module lib

pub enum Mode {
	off
	label
}

pub fn show[T](v T) string {
	return v.label()
}
