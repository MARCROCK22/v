module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub interface Shower {
	str() string
}

fn take(s Shower) string {
	return s.str()
}

pub fn show[T](v T) string {
	return take(v)
}
