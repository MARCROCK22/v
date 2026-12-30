module lib

pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	return match v {
		.y { 'y' }
		else { 'other' }
	}
}
