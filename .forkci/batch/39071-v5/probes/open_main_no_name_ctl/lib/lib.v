module lib

pub fn f[T](v T) string {
	return match v {
		.y { 'y' }
		.on { 'on' }
	}
}
