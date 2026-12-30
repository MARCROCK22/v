module lib

pub enum Mode {
	off
	on = 4
	label
	next
}

pub fn f[T](l []T) []string {
	return l.map(it.label())
}
