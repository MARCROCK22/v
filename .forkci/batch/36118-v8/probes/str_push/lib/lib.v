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

pub fn show[T](v T) string {
	mut l := []Shower{}
	l << v
	return l[0].str()
}
