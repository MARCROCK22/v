module lib

@[non_exhaustive]
pub enum Mode {
	off
	on = 4
}

pub fn f[T](l []T) string {
	mut s := ''
	for v in l {
		s += match v {
			.y { 'y' }
			.on { 'on' }
		}
	}
	return s
}
