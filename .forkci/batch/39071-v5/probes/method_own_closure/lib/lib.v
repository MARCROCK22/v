module lib

pub enum Mode {
	off
	on = 4
	label
	next
}

pub fn f[T](v T) string {
	g := fn [v] () string {
		return v.label()
	}
	return g()
}
