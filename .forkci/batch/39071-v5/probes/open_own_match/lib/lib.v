module lib

@[non_exhaustive]
pub enum Mode {
	off
	on = 4
}

pub fn f[T](v T) string {
	match v {
		.y { return 'y' }
		.on { return 'on' }
	}
}
